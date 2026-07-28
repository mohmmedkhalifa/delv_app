import { Controller, Get, Query, BadRequestException } from '@nestjs/common'
import { ApiTags, ApiOperation, ApiBearerAuth } from '@nestjs/swagger'
import { AdminService } from './admin.service'
import { OrderService } from '@modules/order/order.service'
import { CaptainService } from '@modules/captain/captain.service'
import { SubscriptionService } from '@modules/subscription/subscription.service'
import { ComplaintService } from '@modules/complaint/complaint.service'
import { Roles } from '@common/decorators/roles.decorator'
import { CurrentUser } from '@common/decorators/current-user.decorator'

@ApiTags('admin')
@Controller('admin')
@ApiBearerAuth('JWT')
@Roles('administrator')
export class AdminController {
  constructor(
    private readonly adminService: AdminService,
    private readonly orderService: OrderService,
    private readonly captainService: CaptainService,
    private readonly subscriptionService: SubscriptionService,
    private readonly complaintService: ComplaintService,
  ) {}

  @Get('dashboard')
  @ApiOperation({ summary: 'Get admin dashboard statistics' })
  async getDashboard() {
    const [dashboard, orderStats, captainStats, subscriptionStats, complaintStats] = await Promise.all([
      this.adminService.getDashboardStats(),
      this.orderService.getAdminStats(),
      this.captainService.getAdminStats(),
      this.subscriptionService.getStats(),
      this.complaintService.getStats(),
    ])

    return {
      success: true,
      data: {
        dashboard,
        orders: orderStats,
        captains: captainStats,
        subscriptions: subscriptionStats,
        complaints: complaintStats,
      },
    }
  }

  @Get('reports')
  @ApiOperation({ summary: 'Generate reports' })
  async getReports(@Query('type') type: string) {
    if (!type) {
      throw new BadRequestException('Report type is required')
    }

    const validTypes = ['revenue', 'deliveries', 'subscriptions', 'complaints', 'user-growth', 'ratings']
    if (!validTypes.includes(type)) {
      throw new BadRequestException(`Invalid report type. Valid types: ${validTypes.join(', ')}`)
    }

    let report: any
    switch (type) {
      case 'deliveries':
        report = await this.orderService.getAdminStats()
        break
      case 'subscriptions':
        report = await this.subscriptionService.getStats()
        break
      case 'complaints':
        report = await this.complaintService.getStats()
        break
      default:
        report = await this.adminService.getReports(type)
    }

    return { success: true, data: report }
  }

  @Get('users/stats')
  @ApiOperation({ summary: 'Get user statistics' })
  async getUserStats() {
    return { success: true, data: await this.adminService.getUserStats() }
  }
}
