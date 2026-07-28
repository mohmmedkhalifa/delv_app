import { IsString, IsOptional, IsEnum, IsUUID } from 'class-validator'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger'

export class CreateChatMessageDto {
  @ApiProperty({ description: 'Order ID' })
  @IsUUID()
  orderId: string

  @ApiProperty({ description: 'Receiver ID' })
  @IsUUID()
  receiverId: string

  @ApiProperty({ description: 'Receiver type (user or captain)' })
  @IsEnum(['user', 'captain'])
  receiverType: string

  @ApiProperty({ description: 'Message content' })
  @IsString()
  message: string

  @ApiPropertyOptional({ description: 'Image attachment URL' })
  @IsString() @IsOptional()
  image?: string
}

export class MarkAsReadDto {
  @ApiProperty({ description: 'Message IDs to mark as read', type: [String] })
  @IsUUID('4', { each: true })
  messageIds: string[]
}

export class SendMessageDto {
  @ApiProperty({ description: 'Receiver ID' })
  @IsUUID()
  receiverId: string

  @ApiProperty({ description: 'Receiver type' })
  @IsEnum(['user', 'captain'])
  receiverType: string

  @ApiPropertyOptional({ description: 'Order ID' })
  @IsUUID() @IsOptional()
  orderId?: string

  @ApiProperty({ description: 'Message content' })
  @IsString()
  message: string

  @ApiPropertyOptional({ description: 'Image attachment URL' })
  @IsString() @IsOptional()
  image?: string
}
