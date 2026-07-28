import { Module } from '@nestjs/common'
import { TypeOrmModule } from '@nestjs/typeorm'
import { SubscriptionController } from './subscription.controller'
import { SubscriptionService } from './subscription.service'
import { Subscription } from './subscription.entity'
import { Captain } from '@modules/captain/captain.entity'

@Module({
  imports: [TypeOrmModule.forFeature([Subscription, Captain])],
  controllers: [SubscriptionController],
  providers: [SubscriptionService],
  exports: [SubscriptionService],
})
export class SubscriptionModule {}
