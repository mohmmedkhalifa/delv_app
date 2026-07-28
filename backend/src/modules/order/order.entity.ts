import {
  Column,
  Entity,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
  OneToMany,
} from 'typeorm'
import { User } from '@modules/user/user.entity'
import { Captain } from '@modules/captain/captain.entity'
import { ChatMessage } from '@modules/chat/chat-message.entity'

export enum OrderStatus {
  PENDING = 'pending',
  ACCEPTED = 'accepted',
  ON_THE_WAY_TO_PICKUP = 'on_the_way_to_pickup',
  PICKED_UP = 'picked_up',
  IN_DELIVERY = 'in_delivery',
  DELIVERED = 'delivered',
  CANCELLED = 'cancelled',
}

@Entity('orders')
export class Order {
  @PrimaryGeneratedColumn('uuid')
  id: string

  @Column({ name: 'customer_id', type: 'uuid' })
  customerId: string

  @Column({ name: 'captain_id', type: 'uuid', nullable: true })
  captainId: string

  @Column({ name: 'status', type: 'enum', enum: OrderStatus, default: OrderStatus.PENDING })
  status: OrderStatus

  @Column({ name: 'pickup_latitude', type: 'decimal', precision: 10, scale: 6, nullable: true })
  pickupLatitude: number

  @Column({ name: 'pickup_longitude', type: 'decimal', precision: 10, scale: 6, nullable: true })
  pickupLongitude: number

  @Column({ name: 'pickup_address', type: 'text', nullable: true })
  pickupAddress: string

  @Column({ name: 'delivery_latitude', type: 'decimal', precision: 10, scale: 6, nullable: true })
  deliveryLatitude: number

  @Column({ name: 'delivery_longitude', type: 'decimal', precision: 10, scale: 6, nullable: true })
  deliveryLongitude: number

  @Column({ name: 'delivery_address', type: 'text', nullable: true })
  deliveryAddress: string

  @Column({ name: 'item_description', type: 'text', nullable: true })
  itemDescription: string

  @Column({ name: 'item_weight', type: 'decimal', precision: 10, scale: 2, nullable: true })
  itemWeight: number

  @Column({ name: 'item_value', type: 'decimal', precision: 10, scale: 2, nullable: true })
  itemValue: number

  @Column({ name: 'pickup_instructions', type: 'text', nullable: true })
  pickupInstructions: string

  @Column({ name: 'delivery_instructions', type: 'text', nullable: true })
  deliveryInstructions: string

  @Column({ name: 'pickup_estimated_time', type: 'timestamp', nullable: true })
  pickupEstimatedTime: Date

  @Column({ name: 'delivery_estimated_time', type: 'timestamp', nullable: true })
  deliveryEstimatedTime: Date

  @Column({ name: 'maps_instructions', type: 'text', nullable: true })
  mapsInstructions: string

  @Column({ name: 'total_price', type: 'decimal', precision: 10, scale: 2, default: 0 })
  totalPrice: number

  @Column({ name: 'commission', type: 'decimal', precision: 10, scale: 2, default: 0 })
  commission: number

  @Column({ name: 'captain_commission', type: 'decimal', precision: 10, scale: 2, default: 0 })
  captainCommission: number

  @Column({ name: 'notes', type: 'text', nullable: true })
  notes: string

  @Column({ name: 'cancelled_by', type: 'uuid', nullable: true })
  cancelledBy: string

  @Column({ name: 'cancel_reason', type: 'text', nullable: true })
  cancelReason: string

  @Column({ name: 'delivery_fee', type: 'decimal', precision: 10, scale: 2, default: 0 })
  deliveryFee: number

  @Column({ name: 'distance', type: 'decimal', precision: 10, scale: 2, default: 0 })
  distance: number

  @Column({ name: 'duration', type: 'integer', default: 0 })
  duration: number

  @Column({ name: 'rating', type: 'decimal', precision: 3, scale: 1, default: 5.0 })
  rating: number

  @Column({ name: 'review', type: 'text', nullable: true })
  review: string

  @Column({ name: 'reviewed_at', type: 'timestamp', nullable: true })
  reviewedAt: Date

  @Column({ name: 'subscribed', type: 'boolean', default: false })
  subscribed: boolean

  @Column({ name: 'subscription_id', type: 'uuid', nullable: true })
  subscriptionId: string

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date

  @ManyToOne(() => User, (user) => user.orders)
  customer: User

  @ManyToOne(() => Captain, (captain) => captain.orders)
  captain: Captain

  @OneToMany(() => ChatMessage, (message) => message.order)
  messages: ChatMessage[]
}
