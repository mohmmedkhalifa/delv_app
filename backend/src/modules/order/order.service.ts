import {
  Injectable,
  Logger,
  NotFoundException,
  BadRequestException,
} from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import { Order, OrderStatus } from './order.entity'
import { Captain, CaptainStatus } from '@modules/captain/captain.entity'
import { CreateOrderDto, UpdateOrderDto } from './dto/order.dto'
import { PaginationParams } from '@common/validators/pagination.validator'
import * as geolib from 'geolib'

@Injectable()
export class OrderService {
  private readonly logger = new Logger(OrderService.name)

  constructor(
    @InjectRepository(Order)
    private readonly orderRepository: Repository<Order>,
    @InjectRepository(Captain)
    private readonly captainRepository: Repository<Captain>,
  ) {}

  async createOrder(createDto: CreateOrderDto, customerId: string): Promise<Order> {
    const order = this.orderRepository.create({
      ...createDto,
      customerId,
      status: OrderStatus.PENDING,
    })

    const distanceResult = await this.calculateDistance(
      createDto.pickupLatitude,
      createDto.pickupLongitude,
      createDto.deliveryLatitude,
      createDto.deliveryLongitude,
    )

    if (distanceResult) {
      order.distance = distanceResult.distance
      order.duration = distanceResult.duration
    }

    return await this.orderRepository.save(order)
  }

  async calculateDistance(
    lat1: number, lon1: number,
    lat2: number, lon2: number,
  ): Promise<{ distance: number; duration: number }> {
    try {
      const distance = geolib.getDistance(
        { latitude: Number(lat1), longitude: Number(lon1) },
        { latitude: Number(lat2), longitude: Number(lon2) },
      )
      const duration = Math.ceil(distance / 1000 / 5) * 15
      return { distance: distance / 1000, duration }
    } catch {
      return { distance: 0, duration: 0 }
    }
  }

  async findById(orderId: string): Promise<Order> {
    const order = await this.orderRepository.findOne({
      where: { id: orderId },
      relations: ['customer', 'captain'],
    })
    if (!order) {
      throw new NotFoundException(`Order with ID ${orderId} not found`)
    }
    return order
  }

  async assignOrderToCaptain(orderId: string, captainId: string): Promise<Order> {
    const order = await this.findById(orderId)
    const captain = await this.captainRepository.findOne({ where: { id: captainId } })

    if (!captain) {
      throw new NotFoundException('Captain not found')
    }

    if (order.status !== OrderStatus.PENDING) {
      throw new BadRequestException('Order is not pending')
    }

    if (!captain.isSubscribed) {
      throw new BadRequestException('Captain is not subscribed')
    }

    if (captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < new Date()) {
      throw new BadRequestException('Captain subscription has expired')
    }

    if (!captain.available || captain.status !== CaptainStatus.APPROVED) {
      throw new BadRequestException('Captain is not available')
    }

    order.captainId = captainId
    order.status = OrderStatus.ACCEPTED
    order.pickupEstimatedTime = new Date(Date.now() + 15 * 60 * 1000)
    order.deliveryEstimatedTime = new Date(Date.now() + (30 + Number(order.duration)) * 60 * 1000)

    captain.available = false
    captain.status = CaptainStatus.BUSY
    await this.captainRepository.save(captain)

    return await this.orderRepository.save(order)
  }

  async updateOrderStatus(
    orderId: string,
    status: OrderStatus,
    userId: string,
  ): Promise<Order> {
    const order = await this.findById(orderId)

    const validTransitions: Record<string, OrderStatus[]> = {
      [OrderStatus.PENDING]: [OrderStatus.ACCEPTED, OrderStatus.CANCELLED],
      [OrderStatus.ACCEPTED]: [OrderStatus.ON_THE_WAY_TO_PICKUP, OrderStatus.CANCELLED],
      [OrderStatus.ON_THE_WAY_TO_PICKUP]: [OrderStatus.PICKED_UP, OrderStatus.CANCELLED],
      [OrderStatus.PICKED_UP]: [OrderStatus.IN_DELIVERY],
      [OrderStatus.IN_DELIVERY]: [OrderStatus.DELIVERED],
      [OrderStatus.DELIVERED]: [],
      [OrderStatus.CANCELLED]: [],
    }

    const allowed = validTransitions[order.status] || []
    if (!allowed.includes(status)) {
      throw new BadRequestException(`Cannot transition from ${order.status} to ${status}`)
    }

    if (order.captainId && order.captainId !== userId && status !== OrderStatus.CANCELLED) {
      throw new BadRequestException('Only the assigned captain can update this order')
    }

    order.status = status

    if (status === OrderStatus.DELIVERED && order.captainId) {
      const captain = await this.captainRepository.findOne({ where: { id: order.captainId } })
      if (captain) {
        captain.available = true
        captain.status = CaptainStatus.APPROVED
        captain.completedOrders += 1
        await this.captainRepository.save(captain)
      }
    }

    if (status === OrderStatus.CANCELLED) {
      order.cancelledBy = userId
      if (order.captainId) {
        const captain = await this.captainRepository.findOne({ where: { id: order.captainId } })
        if (captain) {
          captain.available = true
          captain.status = CaptainStatus.APPROVED
          await this.captainRepository.save(captain)
        }
      }
    }

    return await this.orderRepository.save(order)
  }

  async cancelOrder(orderId: string, reason: string, userId: string): Promise<void> {
    const order = await this.findById(orderId)

    if (order.customerId !== userId && order.captainId !== userId) {
      throw new BadRequestException('Not your order')
    }

    if (order.status === OrderStatus.DELIVERED || order.status === OrderStatus.CANCELLED) {
      throw new BadRequestException('Cannot cancel this order')
    }

    order.status = OrderStatus.CANCELLED
    order.cancelReason = reason
    order.cancelledBy = userId

    if (order.captainId) {
      const captain = await this.captainRepository.findOne({ where: { id: order.captainId } })
      if (captain) {
        captain.available = true
        captain.status = CaptainStatus.APPROVED
        await this.captainRepository.save(captain)
      }
    }

    await this.orderRepository.save(order)
  }

  async updateOrderDetails(orderId: string, updateDto: UpdateOrderDto, userId: string): Promise<Order> {
    const order = await this.findById(orderId)
    if (order.captainId !== userId) {
      throw new BadRequestException('Only the assigned captain can update order details')
    }
    Object.assign(order, updateDto)
    return await this.orderRepository.save(order)
  }

  async submitOrderRating(
    orderId: string,
    rating: number,
    review: string | undefined,
    customerId: string,
  ): Promise<void> {
    const order = await this.findById(orderId)

    if (order.customerId !== customerId) {
      throw new BadRequestException('Not your order')
    }

    if (order.status !== OrderStatus.DELIVERED) {
      throw new BadRequestException('Can only rate delivered orders')
    }

    order.rating = rating
    order.review = review || null
    order.reviewedAt = new Date()
    await this.orderRepository.save(order)

    if (order.captainId) {
      const captain = await this.captainRepository.findOne({ where: { id: order.captainId } })
      if (captain) {
        const totalRated = captain.completedOrders || 1
        const currentAvg = Number(captain.averageRating) || 5.0
        captain.averageRating = ((currentAvg * (totalRated - 1)) + rating) / totalRated
        captain.rating = rating

        if (Number(captain.averageRating) <= 2.0 && captain.completedOrders >= 5) {
          captain.status = CaptainStatus.FROZEN
          captain.frozenReason = 'Low average rating'
        }

        await this.captainRepository.save(captain)
      }
    }
  }

  async getOrderStats(userId: string): Promise<any> {
    const orders = await this.orderRepository.find({
      where: { customerId: userId },
      select: ['id', 'status', 'createdAt', 'rating', 'totalPrice', 'deliveryFee'],
    })

    const stats = orders.reduce(
      (acc, order) => {
        if (order.status === OrderStatus.PENDING || order.status === OrderStatus.ACCEPTED) acc.pending++
        else if (order.status === OrderStatus.DELIVERED) acc.completed++
        else if (order.status === OrderStatus.CANCELLED) acc.cancelled++
        else acc.onTheWay++
        acc.total++
        return acc
      },
      { total: 0, pending: 0, completed: 0, cancelled: 0, onTheWay: 0 },
    )

    const totalRevenue = orders
      .filter((o) => o.status === OrderStatus.DELIVERED)
      .reduce((sum, o) => sum + Number(o.totalPrice), 0)

    return { ...stats, totalRevenue }
  }

  async findAllOrders(pagination: PaginationParams, filters?: any): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [orders, total] = await this.orderRepository.findAndCount({
      where: filters || {},
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      relations: ['customer', 'captain'],
    })

    return {
      data: orders,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async findUserOrders(userId: string, pagination: PaginationParams): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [orders, total] = await this.orderRepository.findAndCount({
      where: { customerId: userId },
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      relations: ['captain'],
    })

    return {
      data: orders,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async findByCaptainId(captainId: string, pagination: PaginationParams, filters?: any): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [orders, total] = await this.orderRepository.findAndCount({
      where: { captainId, ...(filters || {}) },
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      relations: ['customer'],
    })

    return {
      data: orders,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async getAdminStats(): Promise<any> {
    const total = await this.orderRepository.count()
    const pending = await this.orderRepository.count({ where: { status: OrderStatus.PENDING } })
    const accepted = await this.orderRepository.count({ where: { status: OrderStatus.ACCEPTED } })
    const onTheWay = await this.orderRepository.count({ where: { status: OrderStatus.IN_DELIVERY } })
    const delivered = await this.orderRepository.count({ where: { status: OrderStatus.DELIVERED } })
    const cancelled = await this.orderRepository.count({ where: { status: OrderStatus.CANCELLED } })
    const pickedUp = await this.orderRepository.count({ where: { status: OrderStatus.PICKED_UP } })

    const revenueResult = await this.orderRepository
      .createQueryBuilder('order')
      .where({ status: OrderStatus.DELIVERED })
      .select('COALESCE(SUM(order.totalPrice), 0)', 'total')
      .getRawOne()

    return {
      totalOrders: total,
      pending, accepted, onTheWay, delivered, cancelled, pickedUp,
      totalRevenue: parseFloat(revenueResult.total) || 0,
    }
  }

  async findNearbyOrders(captainId: string, pagination: PaginationParams): Promise<any> {
    const { page, limit } = pagination
    const captain = await this.captainRepository.findOne({ where: { id: captainId } })

    if (!captain) {
      throw new NotFoundException('Captain not found')
    }

    const [orders, total] = await this.orderRepository.findAndCount({
      where: { status: OrderStatus.PENDING, captainId: null } as any,
      skip: (page - 1) * limit,
      take: limit,
      order: { createdAt: 'DESC' },
      relations: ['customer'],
    })

    const ordersWithDistance = orders.map((order) => {
      const distance = geolib.getDistance(
        { latitude: Number(captain.latitude), longitude: Number(captain.longitude) },
        { latitude: Number(order.pickupLatitude), longitude: Number(order.pickupLongitude) },
      )
      return { ...order, distance: distance / 1000 }
    })

    ordersWithDistance.sort((a, b) => a.distance - b.distance)

    return {
      data: ordersWithDistance,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }
}
