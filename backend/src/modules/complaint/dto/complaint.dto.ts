import { IsString, IsOptional, IsEnum, IsUUID } from 'class-validator'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger'

export class CreateComplaintDto {
  @ApiProperty({ description: 'Category', enum: ['abuse', 'fraud', 'fake_information', 'delivery_issue', 'other'] })
  @IsEnum(['abuse', 'fraud', 'fake_information', 'delivery_issue', 'other'])
  category: string

  @ApiProperty({ description: 'Title' })
  @IsString()
  title: string

  @ApiProperty({ description: 'Description' })
  @IsString()
  description: string

  @ApiPropertyOptional({ description: 'Evidence image URL' })
  @IsString() @IsOptional()
  evidence?: string

  @ApiPropertyOptional({ description: 'Captain ID (if complaint is about a captain)' })
  @IsUUID() @IsOptional()
  captainId?: string

  @ApiPropertyOptional({ description: 'Order ID (if complaint is about an order)' })
  @IsUUID() @IsOptional()
  orderId?: string
}

export class ReviewComplaintDto {
  @ApiProperty({ description: 'Resolution notes' })
  @IsString()
  resolutionNotes: string

  @ApiProperty({ description: 'New status', enum: ['in_review', 'resolved', 'closed'] })
  @IsEnum(['in_review', 'resolved', 'closed'])
  status: string
}
