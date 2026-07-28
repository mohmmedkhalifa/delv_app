import {
  Body,
  Controller,
  Get,
  Post,
  Delete,
  Param,
  Query,
  BadRequestException,
} from '@nestjs/common'
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
} from '@nestjs/swagger'
import { ChatService } from './chat.service'
import { SendMessageDto, MarkAsReadDto } from './dto/chat.dto'
import { CurrentUser } from '@common/decorators/current-user.decorator'

@ApiTags('chats')
@Controller('chat')
export class ChatController {
  constructor(private readonly chatService: ChatService) {}

  @Post('send')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Send a message' })
  async sendMessage(
    @CurrentUser() user: any,
    @Body() dto: SendMessageDto,
  ) {
    const message = await this.chatService.sendMessage(user.id, user.type, dto)
    return { success: true, data: message }
  }

  @Get('conversation/:otherUserId')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get conversation between two users' })
  async getConversation(
    @CurrentUser() user: any,
    @Param('otherUserId') otherUserId: string,
    @Query('otherType') otherType: string,
  ) {
    return await this.chatService.getConversation(user.id, otherUserId, {
      me: user.type,
      other: otherType,
    })
  }

  @Get('order/:orderId')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get messages for an order' })
  async getOrderMessages(@Param('orderId') orderId: string) {
    return { success: true, data: await this.chatService.getOrderMessages(orderId) }
  }

  @Post('mark-read')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Mark messages as read' })
  async markAsRead(@Body() dto: MarkAsReadDto) {
    await this.chatService.markAsRead(dto.messageIds)
    return { success: true, message: 'Messages marked as read' }
  }

  @Delete(':messageId')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Delete a message' })
  async deleteMessage(
    @CurrentUser() user: any,
    @Param('messageId') messageId: string,
  ) {
    await this.chatService.deleteMessage(messageId, user.id)
    return { success: true, message: 'Message deleted' }
  }

  @Get('unread-count')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get unread message count' })
  async getUnreadCount(@CurrentUser() user: any) {
    const count = await this.chatService.getUnreadCount(user.id, user.type)
    return { success: true, data: { count } }
  }
}
