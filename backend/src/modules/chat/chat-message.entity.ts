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

export enum ChatMessageStatus {
  SENT = 'sent',
  READ = 'read',
  FAILED = 'failed',
}

@Entity('chat_messages')
export class ChatMessage {
  @PrimaryGeneratedColumn('uuid')
  id: string

  @Column({ name: 'order_id', type: 'uuid', nullable: true })
  orderId: string

  @Column({ name: 'sender_id', type: 'uuid' })
  senderId: string

  @Column({ name: 'receiver_id', type: 'uuid', nullable: true })
  receiverId: string

  @Column({ name: 'sender_type', type: 'enum', enum: ['user', 'captain'] })
  senderType: string

  @Column({ name: 'receiver_type', type: 'enum', enum: ['user', 'captain'] })
  receiverType: string

  @Column({ name: 'message', type: 'text', nullable: true })
  message: string

  @Column({ name: 'image', type: 'varchar', nullable: true })
  image: string

  @Column({ name: 'status', type: 'enum', enum: ChatMessageStatus, default: ChatMessageStatus.SENT })
  status: ChatMessageStatus

  @Column({ name: 'is_public', type: 'boolean', default: false })
  isPublic: boolean

  @Column({ name: 'read_at', type: 'timestamp', nullable: true })
  readAt: Date

  @Column({ name: 'deleted', type: 'boolean', default: false })
  deleted: boolean

  @Column({ name: 'deleted_at', type: 'timestamp', nullable: true })
  deletedAt: Date

  @ManyToOne(() => User, (user) => user.sentMessages)
  sender: User

  @ManyToOne(() => Captain, (captain) => captain.sentMessages)
  senderCaptain: Captain

  @ManyToOne(() => User, (user) => user.receivedMessages)
  receiver: User

  @ManyToOne(() => Captain, (captain) => captain.receivedMessages)
  receiverCaptain: Captain

  @ManyToOne(() => Order, (order) => order.messages)
  order: Order

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date
}
