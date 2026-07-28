import {
  Column,
  Entity,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
  OneToMany,
} from 'typeorm'
import { Order } from '@modules/order/order.entity'
import { Subscription } from '@modules/subscription/subscription.entity'
import { ChatMessage } from '@modules/chat/chat-message.entity'
import { Complaint } from '@modules/complaint/complaint.entity'

export enum CaptainStatus {
  PENDING = 'pending',
  APPROVED = 'approved',
  REJECTED = 'rejected',
  BUSY = 'busy',
  OFFLINE = 'offline',
  FROZEN = 'frozen',
}

export enum VehicleType {
  MOTORCYCLE = 'MOTORCYCLE',
  CAR = 'CAR',
  TRUCK = 'TRUCK',
  BICYCLE = 'BICYCLE',
}

@Entity('captains')
export class Captain {
  @PrimaryGeneratedColumn('uuid')
  id: string

  @Column({ name: 'full_name', type: 'varchar', length: 100 })
  fullName: string

  @Column({ name: 'national_id', type: 'varchar', unique: true, length: 50 })
  nationalId: string

  @Column({ name: 'national_id_image', type: 'varchar', nullable: true })
  nationalIdImage: string

  @Column({ name: 'phone', type: 'varchar', length: 20, unique: true })
  phone: string

  @Column({ name: 'email', type: 'varchar', unique: true, nullable: true })
  email: string

  @Column({ type: 'text', nullable: true })
  address: string

  @Column({ name: 'latitude', type: 'decimal', precision: 10, scale: 6, nullable: true })
  latitude: number

  @Column({ name: 'longitude', type: 'decimal', precision: 10, scale: 6, nullable: true })
  longitude: number

  @Column({ name: 'profile_image', type: 'varchar', nullable: true })
  profileImage: string

  @Column({ name: 'password', type: 'varchar', length: 255 })
  password: string

  @Column({ name: 'vehicle_type', type: 'enum', enum: VehicleType })
  vehicleType: VehicleType

  @Column({ name: 'vehicle_model', type: 'varchar', length: 100, nullable: true })
  vehicleModel: string

  @Column({ name: 'vehicle_plate', type: 'varchar', length: 20, nullable: true })
  vehiclePlate: string

  @Column({ name: 'vehicle_image', type: 'varchar', nullable: true })
  vehicleImage: string

  @Column({ name: 'vehicle_information', type: 'text', nullable: true })
  vehicleInformation: string

  @Column({ name: 'status', type: 'enum', enum: CaptainStatus, default: CaptainStatus.PENDING })
  status: CaptainStatus

  @Column({ type: 'decimal', precision: 3, scale: 1, default: 5.0 })
  rating: number

  @Column({ name: 'total_orders', type: 'int', default: 0 })
  totalOrders: number

  @Column({ name: 'completed_orders', type: 'int', default: 0 })
  completedOrders: number

  @Column({ name: 'average_rating', type: 'decimal', precision: 3, scale: 1, default: 5.0 })
  averageRating: number

  @Column({ name: 'commission_rate', type: 'decimal', precision: 5, scale: 2, default: 15.0 })
  commissionRate: number

  @Column({ name: 'frozen_until', type: 'timestamp', nullable: true })
  frozenUntil: Date

  @Column({ name: 'frozen_reason', type: 'text', nullable: true })
  frozenReason: string

  @Column({ name: 'available', type: 'boolean', default: true })
  available: boolean

  @Column({ name: 'is_subscribed', type: 'boolean', default: false })
  isSubscribed: boolean

  @Column({ name: 'subscription_expires_at', type: 'timestamp', nullable: true })
  subscriptionExpiresAt: Date

  @Column({ name: 'notification_token', type: 'varchar', nullable: true })
  notificationToken: string

  @Column({ name: 'device_id', type: 'varchar', nullable: true })
  deviceId: string

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date

  @OneToMany(() => Order, (order) => order.captain)
  orders: Order[]

  @OneToMany(() => Subscription, (subscription) => subscription.captain)
  subscriptions: Subscription[]

  @OneToMany(() => ChatMessage, (message) => message.senderCaptain)
  sentMessages: ChatMessage[]

  @OneToMany(() => ChatMessage, (message) => message.receiverCaptain)
  receivedMessages: ChatMessage[]

  @OneToMany(() => Complaint, (complaint) => complaint.captain)
  complaints: Complaint[]
}
