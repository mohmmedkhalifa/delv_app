import { Injectable, Logger } from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import { User } from '@modules/user/user.entity'
import { Captain } from '@modules/captain/captain.entity'
import { Order, OrderStatus } from '@modules/order/order.entity'
import { Subscription, SubscriptionStatus } from '@modules/subscription/subscription.entity'
import { Complaint, ComplaintStatus } from '@modules/complaint/complaint.entity'

@Injectable()
export class AdminService {
  private readonly logger = new Logger(AdminService.name)

  constructor(
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
    @InjectRepository(Captain)
    private readonly captainRepository: Repository<Captain>,
    @InjectRepository(Order)
    private readonly orderRepository: Repository<Order>,
    @InjectRepository(Subscription)
    private readonly subscriptionRepository: Repository<Subscription>,
    @InjectRepository(Complaint)
    private readonly complaintRepository: Repository<Complaint>,
  ) {}

  async getUserStats(): Promise<any> {
    const total = await this.userRepository.count()
    const active = await this.userRepository.count({ where: { status: 'active' as any } })
    const frozen = await this.userRepository.count({ where: { status: 'frozen' as any } })
    const pending = await this.userRepository.count({ where: { status: 'pending' as any } })

    const recentUsers = await this.userRepository.count({
      where: { createdAt: undefined as any } as any,
    } as any).catch(() => 0)

    return { total, active, frozen, pending }
  }

  async getDashboardStats(): Promise<any> {
    const totalUsers = await this.userRepository.count()
    const totalCaptains = await this.captainRepository.count()
    const activeCaptains = await this.captainRepository.count({ where: { status: 'approved' as any, available: true } })
    const totalOrders = await this.orderRepository.count()
    const frozenAccounts = await this.userRepository.count({ where: { status: 'frozen' as any } }) +
      await this.captainRepository.count({ where: { status: 'frozen' as any } })
    const pendingSubscriptions = await this.subscriptionRepository.count({ where: { status: SubscriptionStatus.PENDING } })
    const pendingComplaints = await this.complaintRepository.count({ where: { status: ComplaintStatus.PENDING } })

    const revenueResult = await this.subscriptionRepository
      .createQueryBuilder('sub')
      .where({ status: SubscriptionStatus.APPROVED })
      .select('COALESCE(SUM(sub.amount), 0)', 'total')
      .getRawOne()

    return {
      users: totalUsers,
      captains: totalCaptains,
      activeCaptains,
      orders: totalOrders,
      revenue: parseFloat(revenueResult.total) || 0,
      pendingSubscriptions,
      complaints: pendingComplaints,
      frozenAccounts,
    }
  }

  async revenueReport(): Promise<any> {
    const subRevenue = await this.subscriptionRepository
      .createQueryBuilder('sub')
      .where({ status: SubscriptionStatus.APPROVED })
      .select('COALESCE(SUM(sub.amount), 0)', 'total')
      .getRawOne()

    const orderRevenue = await this.orderRepository
      .createQueryBuilder('order')
      .where({ status: OrderStatus.DELIVERED })
      .select('COALESCE(SUM(order.totalPrice), 0)', 'total')
      .getRawOne()

    return {
      subscriptionRevenue: parseFloat(subRevenue.total) || 0,
      orderRevenue: parseFloat(orderRevenue.total) || 0,
      totalRevenue: (parseFloat(subRevenue.total) || 0) + (parseFloat(orderRevenue.total) || 0),
    }
  }

  async userGrowthReport(): Promise<any> {
    const userGrowth = await this.userRepository
      .createQueryBuilder('user')
      .select("DATE(user.createdAt)", 'date')
      .addSelect('COUNT(*)', 'count')
      .groupBy("DATE(user.createdAt)")
      .orderBy('date', 'DESC')
      .limit(30)
      .getRawMany()

    const captainGrowth = await this.captainRepository
      .createQueryBuilder('captain')
      .select("DATE(captain.createdAt)", 'date')
      .addSelect('COUNT(*)', 'count')
      .groupBy("DATE(captain.createdAt)")
      .orderBy('date', 'DESC')
      .limit(30)
      .getRawMany()

    return { userGrowth, captainGrowth }
  }

  async getReports(type: string): Promise<any> {
    switch (type) {
      case 'revenue':
        return await this.revenueReport()
      case 'subscriptions':
        const subStats = await this.subscriptionRepository
          .createQueryBuilder('sub')
          .select('sub.status', 'status')
          .addSelect('COUNT(*)', 'count')
          .addSelect('COALESCE(SUM(sub.amount), 0)', 'total')
          .groupBy('sub.status')
          .getRawMany()
        return subStats
      case 'complaints':
        const complaintStats = await this.complaintRepository
          .createQueryBuilder('complaint')
          .select('complaint.status', 'status')
          .addSelect('complaint.category', 'category')
          .addSelect('COUNT(*)', 'count')
          .groupBy('complaint.status, complaint.category')
          .getRawMany()
        return complaintStats
      case 'user-growth':
        return await this.userGrowthReport()
      default:
        return await this.getDashboardStats()
    }
  }
}
