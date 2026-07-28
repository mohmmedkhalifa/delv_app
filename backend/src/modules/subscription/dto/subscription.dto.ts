import {
  IsString,
  IsEnum,
  IsNumber,
  IsOptional,
  IsUUID,
  Min,
  IsDateString,
} from 'class-validator'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger'

export class CreateSubscriptionDto {
  @ApiProperty({ description: 'Captain ID' })
  @IsUUID()
  captainId: string

  @ApiProperty({ description: 'Payment method', enum: ['Jawwal Pay', 'PalPay', 'Bank of Palestine'] })
  @IsEnum(['Jawwal Pay', 'PalPay', 'Bank of Palestine'])
  paymentMethod: string

  @ApiProperty({ description: 'Amount in ILS' })
  @IsNumber()
  @Min(0)
  amount: number

  @ApiProperty({ description: 'Payment receipt image URL' })
  @IsString()
  paymentProofImage: string

  @ApiPropertyOptional({ description: 'Sender name' })
  @IsString() @IsOptional()
  senderName?: string

  @ApiPropertyOptional({ description: 'Transaction date' })
  @IsDateString() @IsOptional()
  transactionDate?: string

  @ApiPropertyOptional({ description: 'Transaction ID' })
  @IsString() @IsOptional()
  transactionId?: string

  @ApiPropertyOptional({ description: 'Additional notes' })
  @IsString() @IsOptional()
  notes?: string
}

export class ReviewSubscriptionDto {
  @ApiProperty({ description: 'Decision', enum: ['approved', 'rejected', 'pending_additional_info'] })
  @IsEnum(['approved', 'rejected', 'pending_additional_info'])
  decision: string

  @ApiPropertyOptional({ description: 'Review note' })
  @IsString() @IsOptional()
  reviewNote?: string

  @ApiPropertyOptional({ description: 'Additional info requested' })
  @IsString() @IsOptional()
  additionalInfoRequested?: string
}
