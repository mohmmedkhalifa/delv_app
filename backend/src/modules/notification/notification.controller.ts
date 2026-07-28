import { Controller, Get, Patch, Param, Query } from '@nestjs/common'
import { ApiTags, ApiOperation, ApiBearerAuth } from '@nestjs/swagger'
import { NotificationService } from './notification.service'
import { CurrentUser } from '@common/decorators/current-user.decorator'

@ApiTags('notifications')
@Controller('notifications')
@ApiBearerAuth('JWT')
export class NotificationController {
  constructor(private readonly notificationService: NotificationService) {}

  @Get()
  @ApiOperation({ summary: 'Get user notifications' })
  async getNotifications(
    @CurrentUser() user: any,
    @Query('page') page?: number,
  ) {
    return await this.notificationService.getUserNotifications(user.id, page || 1)
  }

  @Get('unread-count')
  @ApiOperation({ summary: 'Get unread notification count' })
  async getUnreadCount(@CurrentUser() user: any) {
    const count = await this.notificationService.getUnreadCount(user.id)
    return { success: true, data: { count } }
  }

  @Patch(':id/read')
  @ApiOperation({ summary: 'Mark notification as read' })
  async markAsRead(@Param('id') id: string) {
    await this.notificationService.markAsRead(id)
    return { success: true, message: 'Notification marked as read' }
  }

  @Patch('read-all')
  @ApiOperation({ summary: 'Mark all notifications as read' })
  async markAllAsRead(@CurrentUser() user: any) {
    await this.notificationService.markAllAsRead(user.id)
    return { success: true, message: 'All notifications marked as read' }
  }
}
