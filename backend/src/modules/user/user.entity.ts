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

export enum UserRole {
  ADMINISTRATOR = 'administrator',
  CUSTOMER = 'customer',
  CAPTAIN = 'captain',
}

export enum UserStatus {
  PENDING = 'pending',
  ACTIVE = 'active',
  FROZEN = 'frozen',
  REJECTED = 'rejected',
}

@Entity('users')
export class User {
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

  @Column({ name: 'role', type: 'enum', enum: UserRole, default: UserRole.CUSTOMER })
  role: UserRole

  @Column({ name: 'status', type: 'enum', enum: UserStatus, default: UserStatus.PENDING })
  status: UserStatus

  @Column({ type: 'decimal', precision: 3, scale: 1, default: 5.0 })
  rating: number

  @Column({ name: 'total_orders', type: 'int', default: 0 })
  totalOrders: number

  @Column({ name: 'average_rating', type: 'decimal', precision: 3, scale: 1, default: 5.0 })
  averageRating: number

  @Column({ name: 'frozen_until', type: 'timestamp', nullable: true })
  frozenUntil: Date

  @Column({ name: 'frozen_reason', type: 'text', nullable: true })
  frozenReason: string

  @Column({ name: 'is_subscribed', type: 'boolean', default: false })
  isSubscribed: boolean

  @Column({ name: 'subscription_expires_at', type: 'timestamp', nullable: true })
  subscriptionExpiresAt: Date

  @Column({ name: 'has_appealed', type: 'boolean', default: false })
  hasAppealed: boolean

  @Column({ name: 'appeal_reason', type: 'text', nullable: true })
  appealReason: string

  @Column({ name: 'notification_token', type: 'varchar', nullable: true })
  notificationToken: string

  @Column({ name: 'device_id', type: 'varchar', nullable: true })
  deviceId: string

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date

  @OneToMany(() => Order, (order) => order.customer)
  orders: Order[]

  @OneToMany(() => Subscription, (subscription) => subscription.captain)
  subscriptions: Subscription[]

  @OneToMany(() => ChatMessage, (message) => message.sender)
  sentMessages: ChatMessage[]

  @OneToMany(() => ChatMessage, (message) => message.receiver)
  receivedMessages: ChatMessage[]

  @OneToMany(() => Complaint, (complaint) => complaint.complainant)
  complaintsAsComplainant: Complaint[]

  @OneToMany(() => Complaint, (complaint) => complaint.complainee)
  complaintsAsComplainee: Complaint[]
}
