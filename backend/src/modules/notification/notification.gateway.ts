import { WebSocketGateway, WebSocketServer } from '@nestjs/websockets'
import { Server } from 'socket.io'
import { Logger } from '@nestjs/common'

@WebSocketGateway({
  cors: {
    origin: process.env.CORS_ORIGIN?.split(',') || ['http://localhost:3001', 'http://localhost:3002'],
    credentials: true,
  },
})
export class NotificationGateway {
  private readonly logger = new Logger(NotificationGateway.name)

  @WebSocketServer()
  server: Server

  sendToUser(userId: string, event: string, data: any): void {
    this.server.to(`user:${userId}`).emit(event, data)
  }

  broadcastToAdmins(event: string, data: any): void {
    this.server.to('admins').emit(event, data)
  }
}
