import {
  IsString,
  IsOptional,
  IsNumber,
  IsEnum,
  IsUUID,
  Min,
  Max,
} from 'class-validator'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger'

export class CreateOrderDto {
  @ApiProperty({ description: 'Pickup address' })
  @IsString()
  pickupAddress: string

  @ApiProperty({ description: 'Pickup latitude' })
  @IsNumber()
  @Min(-90) @Max(90)
  pickupLatitude: number

  @ApiProperty({ description: 'Pickup longitude' })
  @IsNumber()
  @Min(-180) @Max(180)
  pickupLongitude: number

  @ApiProperty({ description: 'Delivery address' })
  @IsString()
  deliveryAddress: string

  @ApiProperty({ description: 'Delivery latitude' })
  @IsNumber()
  @Min(-90) @Max(90)
  deliveryLatitude: number

  @ApiProperty({ description: 'Delivery longitude' })
  @IsNumber()
  @Min(-180) @Max(180)
  deliveryLongitude: number

  @ApiPropertyOptional({ description: 'Item description' })
  @IsString() @IsOptional()
  itemDescription?: string

  @ApiPropertyOptional({ description: 'Item weight' })
  @IsNumber() @Min(0) @IsOptional()
  itemWeight?: number

  @ApiPropertyOptional({ description: 'Item value' })
  @IsNumber() @Min(0) @IsOptional()
  itemValue?: number

  @ApiPropertyOptional({ description: 'Pickup instructions' })
  @IsString() @IsOptional()
  pickupInstructions?: string

  @ApiPropertyOptional({ description: 'Delivery instructions' })
  @IsString() @IsOptional()
  deliveryInstructions?: string

  @ApiPropertyOptional({ description: 'Maps instructions' })
  @IsString() @IsOptional()
  mapsInstructions?: string

  @ApiPropertyOptional({ description: 'Total price' })
  @IsNumber() @Min(0) @IsOptional()
  totalPrice?: number

  @ApiPropertyOptional({ description: 'Delivery fee' })
  @IsNumber() @Min(0) @IsOptional()
  deliveryFee?: number

  @ApiPropertyOptional({ description: 'Estimated duration in minutes' })
  @IsNumber() @Min(0) @IsOptional()
  duration?: number

  @ApiPropertyOptional({ description: 'Additional notes' })
  @IsString() @IsOptional()
  notes?: string
}

export class UpdateOrderDto {
  @ApiPropertyOptional({ description: 'Pickup instructions' })
  @IsString() @IsOptional()
  pickupInstructions?: string

  @ApiPropertyOptional({ description: 'Delivery instructions' })
  @IsString() @IsOptional()
  deliveryInstructions?: string

  @ApiPropertyOptional({ description: 'Maps instructions' })
  @IsString() @IsOptional()
  mapsInstructions?: string

  @ApiPropertyOptional({ description: 'Notes' })
  @IsString() @IsOptional()
  notes?: string

  @ApiPropertyOptional({ description: 'Total price' })
  @IsNumber() @Min(0) @IsOptional()
  totalPrice?: number

  @ApiPropertyOptional({ description: 'Delivery fee' })
  @IsNumber() @Min(0) @IsOptional()
  deliveryFee?: number
}

export class RateOrderDto {
  @ApiProperty({ description: 'Rating (1-5)' })
  @IsNumber() @Min(1) @Max(5)
  rating: number

  @ApiPropertyOptional({ description: 'Review text' })
  @IsString() @IsOptional()
  review?: string
}

export class CancelOrderDto {
  @ApiPropertyOptional({ description: 'Cancel reason' })
  @IsString() @IsOptional()
  reason?: string
}
