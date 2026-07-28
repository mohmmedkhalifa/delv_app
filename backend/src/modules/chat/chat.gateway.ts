import { WebSocketGateway, WebSocketServer, SubscribeMessage, MessageBody, ConnectedSocket } from '@nestjs/websockets'
import { Server, Socket } from 'socket.io'
import { Logger } from '@nestjs/common'
import { ChatService } from './chat.service'
import { SendMessageDto } from './dto/chat.dto'

@WebSocketGateway({
  cors: {
    origin: process.env.CORS_ORIGIN?.split(',') || ['http://localhost:3001', 'http://localhost:3002'],
    credentials: true,
  },
})
export class ChatGateway {
  private readonly logger = new Logger(ChatGateway.name)

  @WebSocketServer()
  server: Server

  constructor(private readonly chatService: ChatService) {}

  @SubscribeMessage('join')
  handleJoin(@MessageBody() data: { userId: string }, @ConnectedSocket() client: Socket) {
    client.join(`user:${data.userId}`)
    this.logger.log(`User ${data.userId} joined room`)
  }

  @SubscribeMessage('join_order')
  handleJoinOrder(@MessageBody() data: { orderId: string }, @ConnectedSocket() client: Socket) {
    client.join(`order:${data.orderId}`)
    this.logger.log(`Client joined order room: ${data.orderId}`)
  }

  @SubscribeMessage('send_message')
  async handleMessage(
    @MessageBody() data: { senderId: string; senderType: string } & SendMessageDto,
    @ConnectedSocket() client: Socket,
  ) {
    const message = await this.chatService.sendMessage(data.senderId, data.senderType, data)

    this.server.to(`user:${data.receiverId}`).emit('new_message', message)
    if (data.orderId) {
      this.server.to(`order:${data.orderId}`).emit('new_message', message)
    }
    client.emit('message_sent', message)

    return message
  }

  @SubscribeMessage('mark_read')
  async handleMarkRead(@MessageBody() data: { messageIds: string[] }) {
    await this.chatService.markAsRead(data.messageIds)
    return { success: true }
  }

  @SubscribeMessage('leave_order')
  handleLeaveOrder(@MessageBody() data: { orderId: string }, @ConnectedSocket() client: Socket) {
    client.leave(`order:${data.orderId}`)
  }
}
