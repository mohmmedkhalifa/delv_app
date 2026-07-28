import { Module } from '@nestjs/common'
import { TypeOrmModule } from '@nestjs/typeorm'
import { NotificationController } from './notification.controller'
import { NotificationService } from './notification.service'
import { NotificationGateway } from './notification.gateway'
import { Notification } from './notification.entity'
import { User } from '@modules/user/user.entity'
import { Captain } from '@modules/captain/captain.entity'

@Module({
  imports: [TypeOrmModule.forFeature([Notification, User, Captain])],
  controllers: [NotificationController],
  providers: [NotificationService, NotificationGateway],
  exports: [NotificationService, NotificationGateway],
})
export class NotificationModule {}
