import {
  Injectable,
  Logger,
  NotFoundException,
} from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import { ChatMessage, ChatMessageStatus } from './chat-message.entity'
import { SendMessageDto } from './dto/chat.dto'

@Injectable()
export class ChatService {
  private readonly logger = new Logger(ChatService.name)

  constructor(
    @InjectRepository(ChatMessage)
    private readonly chatRepository: Repository<ChatMessage>,
  ) {}

  async sendMessage(senderId: string, senderType: string, dto: SendMessageDto): Promise<ChatMessage> {
    const message = this.chatRepository.create({
      senderId,
      senderType,
      receiverId: dto.receiverId,
      receiverType: dto.receiverType,
      orderId: dto.orderId || null,
      message: dto.message,
      image: dto.image || null,
      status: ChatMessageStatus.SENT,
    })

    return await this.chatRepository.save(message)
  }

  async getConversation(userId: string, otherUserId: string, userTypes: { me: string; other: string }): Promise<any> {
    const messages = await this.chatRepository.find({
      where: [
        { senderId: userId, senderType: userTypes.me, receiverId: otherUserId, receiverType: userTypes.other },
        { senderId: otherUserId, senderType: userTypes.other, receiverId: userId, receiverType: userTypes.me },
      ],
      order: { createdAt: 'ASC' },
    })

    return { data: messages }
  }

  async getOrderMessages(orderId: string): Promise<ChatMessage[]> {
    return this.chatRepository.find({
      where: { orderId },
      order: { createdAt: 'ASC' },
    })
  }

  async markAsRead(messageIds: string[]): Promise<void> {
    await this.chatRepository.update(
      messageIds.map((id) => ({ id })),
      { status: ChatMessageStatus.READ, readAt: new Date() } as any,
    )
  }

  async deleteMessage(messageId: string, userId: string): Promise<void> {
    const message = await this.chatRepository.findOne({ where: { id: messageId } })
    if (!message) {
      throw new NotFoundException('Message not found')
    }
    if (message.senderId !== userId) {
      throw new NotFoundException('Message not found')
    }
    message.deleted = true
    message.deletedAt = new Date()
    await this.chatRepository.save(message)
  }

  async getUnreadCount(userId: string, userType: string): Promise<number> {
    return this.chatRepository.count({
      where: {
        receiverId: userId,
        receiverType: userType,
        status: ChatMessageStatus.SENT,
      },
    })
  }
}
