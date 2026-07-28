import {
  Column,
  Entity,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
  OneToOne,
  OneToMany,
  JoinColumn,
} from 'typeorm'
import { Captain } from '@modules/captain/captain.entity'
import { Order } from '@modules/order/order.entity'

export enum PaymentMethod {
  JAWWAL_PAY = 'Jawwal Pay',
  PAL_PAY = 'PalPay',
  BANK_OF_PALESTINE = 'Bank of Palestine',
}

export enum SubscriptionStatus {
  PENDING = 'pending',
  APPROVED = 'approved',
  REJECTED = 'rejected',
  PENDING_ADDITIONAL_INFO = 'pending_additional_info',
  EXPIRED = 'expired',
}

@Entity('subscriptions')
export class Subscription {
  @PrimaryGeneratedColumn('uuid')
  id: string

  @Column({ name: 'captain_id', type: 'uuid' })
  captainId: string

  @Column({ name: 'payment_proof_image', type: 'varchar', nullable: true })
  paymentProofImage: string

  @Column({ name: 'payment_method', type: 'enum', enum: PaymentMethod })
  paymentMethod: PaymentMethod

  @Column({ name: 'amount', type: 'decimal', precision: 10, scale: 2, default: 10.0 })
  amount: number

  @Column({ name: 'sender_name', type: 'varchar', nullable: true })
  senderName: string

  @Column({ name: 'transaction_date', type: 'timestamp', nullable: true })
  transactionDate: Date

  @Column({ name: 'transaction_id', type: 'varchar', unique: true, nullable: true })
  transactionId: string

  @Column({ name: 'status', type: 'enum', enum: SubscriptionStatus, default: SubscriptionStatus.PENDING })
  status: SubscriptionStatus

  @Column({ name: 'reviewed_by', type: 'uuid', nullable: true })
  reviewedBy: string

  @Column({ name: 'reviewed_at', type: 'timestamp', nullable: true })
  reviewedAt: Date

  @Column({ name: 'review_note', type: 'text', nullable: true })
  reviewNote: string

  @Column({ name: 'notes', type: 'text', nullable: true })
  notes: string

  @Column({ name: 'expired_at', type: 'timestamp', nullable: true })
  expiredAt: Date

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date

  @OneToOne(() => Captain, (captain) => captain.subscriptions)
  @JoinColumn({ name: 'captain_id' })
  captain: Captain

  @OneToMany(() => Order, (order) => order.subscriptionId)
  orders: Order[]
}
