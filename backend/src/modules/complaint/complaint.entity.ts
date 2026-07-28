import {
  Column,
  Entity,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
  ManyToOne,
} from 'typeorm'
import { User } from '@modules/user/user.entity'
import { Captain } from '@modules/captain/captain.entity'
import { Order } from '@modules/order/order.entity'

export enum ComplaintStatus {
  PENDING = 'pending',
  IN_REVIEW = 'in_review',
  RESOLVED = 'resolved',
  CLOSED = 'closed',
}

export enum ComplaintCategory {
  ABUSE = 'abuse',
  FRAUD = 'fraud',
  FAKE_INFORMATION = 'fake_information',
  DELIVERY_ISSUE = 'delivery_issue',
  OTHER = 'other',
}

@Entity('complaints')
export class Complaint {
  @PrimaryGeneratedColumn('uuid')
  id: string

  @Column({ name: 'complainant_id', type: 'uuid' })
  complainantId: string

  @Column({ name: 'complainant_type', type: 'enum', enum: ['user', 'captain'] })
  complainantType: string

  @Column({ name: 'captain_id', type: 'uuid', nullable: true })
  captainId: string

  @Column({ name: 'order_id', type: 'uuid', nullable: true })
  orderId: string

  @Column({ name: 'category', type: 'enum', enum: ComplaintCategory })
  category: ComplaintCategory

  @Column({ name: 'title', type: 'varchar', length: 200 })
  title: string

  @Column({ name: 'description', type: 'text' })
  description: string

  @Column({ name: 'evidence', type: 'varchar', nullable: true })
  evidence: string

  @Column({ name: 'status', type: 'enum', enum: ComplaintStatus, default: ComplaintStatus.PENDING })
  status: ComplaintStatus

  @Column({ name: 'resolved_by', type: 'uuid', nullable: true })
  resolvedBy: string

  @Column({ name: 'resolution_notes', type: 'text', nullable: true })
  resolutionNotes: string

  @Column({ name: 'resolution_date', type: 'timestamp', nullable: true })
  resolutionDate: Date

  @Column({ name: 'archived', type: 'boolean', default: false })
  archived: boolean

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date

  @ManyToOne(() => User, (user) => user.complaintsAsComplainant)
  complainant: User

  @ManyToOne(() => User, (user) => user.complaintsAsComplainee)
  complainee: User

  @ManyToOne(() => Captain, (captain) => captain.complaints)
  captain: Captain

  @ManyToOne(() => Order, (order) => order.messages)
  order: Order
}
