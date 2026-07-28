import { Module } from '@nestjs/common'
import { TypeOrmModule } from '@nestjs/typeorm'
import { AdminController } from './admin.controller'
import { AdminService } from './admin.service'
import { User } from '@modules/user/user.entity'
import { Captain } from '@modules/captain/captain.entity'
import { Order } from '@modules/order/order.entity'
import { Subscription } from '@modules/subscription/subscription.entity'
import { Complaint } from '@modules/complaint/complaint.entity'
import { OrderModule } from '@modules/order/order.module'
import { CaptainModule } from '@modules/captain/captain.module'
import { SubscriptionModule } from '@modules/subscription/subscription.module'
import { ComplaintModule } from '@modules/complaint/complaint.module'

@Module({
  imports: [
    TypeOrmModule.forFeature([User, Captain, Order, Subscription, Complaint]),
    OrderModule,
    CaptainModule,
    SubscriptionModule,
    ComplaintModule,
  ],
  controllers: [AdminController],
  providers: [AdminService],
  exports: [AdminService],
})
export class AdminModule {}
