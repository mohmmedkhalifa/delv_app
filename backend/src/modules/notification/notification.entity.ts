import {
  Column,
  Entity,
  PrimaryGeneratedColumn,
  CreateDateColumn,
} from 'typeorm'

export enum NotificationType {
  REGISTRATION_APPROVED = 'registration_approved',
  REGISTRATION_REJECTED = 'registration_rejected',
  DELIVERY_ACCEPTED = 'delivery_accepted',
  DELIVERY_COMPLETED = 'delivery_completed',
  ACCOUNT_FROZEN = 'account_frozen',
  NEW_ORDER = 'new_order',
  SUBSCRIPTION_APPROVED = 'subscription_approved',
  SUBSCRIPTION_REJECTED = 'subscription_rejected',
  SUBSCRIPTION_EXPIRING = 'subscription_expiring',
  COMPLAINT_UPDATE = 'complaint_update',
  NEW_REGISTRATION = 'new_registration',
  NEW_SUBSCRIPTION_REQUEST = 'new_subscription_request',
  NEW_COMPLAINT = 'new_complaint',
  SUSPICIOUS_ACTIVITY = 'suspicious_activity',
}

@Entity('notifications')
export class Notification {
  @PrimaryGeneratedColumn('uuid')
  id: string

  @Column({ name: 'user_id', type: 'uuid' })
  userId: string

  @Column({ name: 'user_type', type: 'enum', enum: ['user', 'captain', 'admin'] })
  userType: string

  @Column({ name: 'type', type: 'enum', enum: NotificationType })
  type: NotificationType

  @Column({ name: 'title', type: 'varchar', length: 200 })
  title: string

  @Column({ name: 'body', type: 'text' })
  body: string

  @Column({ name: 'data', type: 'json', nullable: true })
  data: any

  @Column({ name: 'is_read', type: 'boolean', default: false })
  isRead: boolean

  @Column({ name: 'read_at', type: 'timestamp', nullable: true })
  readAt: Date

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date
}
