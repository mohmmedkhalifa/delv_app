import {
  Body,
  Controller,
  Get,
  Param,
  Patch,
  Post,
  Query,
  BadRequestException,
} from '@nestjs/common'
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
} from '@nestjs/swagger'
import { OrderService } from './order.service'
import { CreateOrderDto, UpdateOrderDto, RateOrderDto, CancelOrderDto } from './dto/order.dto'
import { Roles } from '@common/decorators/roles.decorator'
import { CurrentUser } from '@common/decorators/current-user.decorator'
import { Pagination } from '@common/decorators/pagination.decorator'

@ApiTags('orders')
@Controller('orders')
export class OrderController {
  constructor(private readonly orderService: OrderService) {}

  @Post()
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Create a new order (customer)' })
  async createOrder(
    @Body() createOrderDto: CreateOrderDto,
    @CurrentUser() user: any,
  ) {
    const order = await this.orderService.createOrder(createOrderDto, user.id)
    return {
      success: true,
      message: 'Order created successfully',
      data: order,
    }
  }

  @Get()
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get all orders (admin only)' })
  async findAll(
    @Pagination() pagination: any,
    @Query('status') status?: string,
    @Query('customerId') customerId?: string,
    @Query('captainId') captainId?: string,
  ) {
    const filters: any = {}
    if (status) filters.status = status
    if (customerId) filters.customerId = customerId
    if (captainId) filters.captainId = captainId
    return await this.orderService.findAllOrders(pagination, filters)
  }

  @Get('my-orders')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get customer orders' })
  async findMyOrders(
    @CurrentUser() user: any,
    @Pagination() pagination: any,
  ) {
    return await this.orderService.findUserOrders(user.id, pagination)
  }

  @Get('captain/orders')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get captain orders' })
  async findCaptainOrders(
    @CurrentUser() user: any,
    @Pagination() pagination: any,
    @Query('status') status?: string,
  ) {
    return await this.orderService.findByCaptainId(
      user.id,
      pagination,
      status ? { status } : undefined,
    )
  }

  @Get('stats')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get order statistics (customer)' })
  async getOrderStats(@CurrentUser() user: any) {
    return {
      success: true,
      data: await this.orderService.getOrderStats(user.id),
    }
  }

  @Get('admin/stats')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get admin order statistics' })
  async getAdminStats() {
    return {
      success: true,
      data: await this.orderService.getAdminStats(),
    }
  }

  @Get('nearby')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Find nearby pending orders (captain)' })
  async findNearbyOrders(
    @CurrentUser() user: any,
    @Pagination() pagination: any,
  ) {
    return await this.orderService.findNearbyOrders(user.id, pagination)
  }

  @Get('mapping-info/:id')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get mapping info for order' })
  async getMappingInfo(@Param('id') id: string) {
    const order = await this.orderService.findById(id)
    return {
      success: true,
      data: {
        pickupAddress: order.pickupAddress,
        pickupCoordinates: {
          latitude: order.pickupLatitude,
          longitude: order.pickupLongitude,
        },
        deliveryAddress: order.deliveryAddress,
        deliveryCoordinates: {
          latitude: order.deliveryLatitude,
          longitude: order.deliveryLongitude,
        },
        mapsInstructions: order.mapsInstructions,
        distance: order.distance,
        duration: order.duration,
      },
    }
  }

  @Get(':id')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get order by ID' })
  async findOne(@Param('id') id: string) {
    const order = await this.orderService.findById(id)
    return { success: true, data: order }
  }

  @Patch(':id/update')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Update order details (captain)' })
  async updateOrder(
    @Param('id') id: string,
    @Body() updateOrderDto: UpdateOrderDto,
    @CurrentUser() user: any,
  ) {
    const order = await this.orderService.updateOrderDetails(id, updateOrderDto, user.id)
    return {
      success: true,
      message: 'Order details updated successfully',
      data: order,
    }
  }

  @Patch(':id/accept')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Accept order (captain)' })
  async acceptOrder(
    @Param('id') id: string,
    @CurrentUser() user: any,
  ) {
    const order = await this.orderService.assignOrderToCaptain(id, user.id)
    return {
      success: true,
      message: 'Order accepted successfully',
      data: order,
    }
  }

  @Patch(':id/cancel')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Cancel order' })
  async cancelOrder(
    @Param('id') id: string,
    @Body() body: CancelOrderDto,
    @CurrentUser() user: any,
  ) {
    await this.orderService.cancelOrder(id, body.reason || 'Cancelled by user', user.id)
    return { success: true, message: 'Order cancelled successfully' }
  }

  @Patch(':id/on-the-way')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Mark as on the way to pickup (captain)' })
  async onTheWay(
    @Param('id') id: string,
    @CurrentUser() user: any,
  ) {
    const order = await this.orderService.updateOrderStatus(id, 'on_the_way_to_pickup' as any, user.id)
    return { success: true, message: 'On the way to pickup', data: order }
  }

  @Patch(':id/pickup')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Mark as picked up (captain)' })
  async pickupOrder(
    @Param('id') id: string,
    @CurrentUser() user: any,
  ) {
    const order = await this.orderService.updateOrderStatus(id, 'picked_up' as any, user.id)
    return { success: true, message: 'Order picked up', data: order }
  }

  @Patch(':id/in-delivery')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Start delivery (captain)' })
  async startDelivery(
    @Param('id') id: string,
    @CurrentUser() user: any,
  ) {
    const order = await this.orderService.updateOrderStatus(id, 'in_delivery' as any, user.id)
    return { success: true, message: 'Delivery started', data: order }
  }

  @Patch(':id/delivered')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Mark as delivered (captain)' })
  async deliverOrder(
    @Param('id') id: string,
    @Body() rateOrderDto: RateOrderDto,
    @CurrentUser() user: any,
  ) {
    await this.orderService.updateOrderStatus(id, 'delivered' as any, user.id)
    await this.orderService.submitOrderRating(
      id,
      rateOrderDto.rating,
      rateOrderDto.review,
      user.id,
    )
    return { success: true, message: 'Order delivered successfully' }
  }
}
