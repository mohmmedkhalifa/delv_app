import {
  IsString,
  IsOptional,
  MinLength,
  MaxLength,
  IsEnum,
  IsNumber,
  IsEmail,
  IsBoolean,
} from 'class-validator'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger'

export class CreateCaptainDto {
  @ApiProperty({ description: 'Full name' })
  @IsString()
  @MinLength(2)
  @MaxLength(100)
  fullName: string

  @ApiProperty({ description: 'National ID' })
  @IsString()
  @MinLength(9)
  @MaxLength(14)
  nationalId: string

  @ApiPropertyOptional({ description: 'National ID image URL' })
  @IsString()
  @IsOptional()
  nationalIdImage?: string

  @ApiProperty({ description: 'Phone number' })
  @IsString()
  @MinLength(7)
  @MaxLength(20)
  phone: string

  @ApiPropertyOptional({ description: 'Email address' })
  @IsEmail()
  @IsOptional()
  email?: string

  @ApiPropertyOptional({ description: 'Address' })
  @IsString()
  @IsOptional()
  address?: string

  @ApiPropertyOptional({ description: 'Latitude coordinate' })
  @IsNumber()
  @IsOptional()
  latitude?: number

  @ApiPropertyOptional({ description: 'Longitude coordinate' })
  @IsNumber()
  @IsOptional()
  longitude?: number

  @ApiPropertyOptional({ description: 'Profile image URL' })
  @IsString()
  @IsOptional()
  profileImage?: string

  @ApiProperty({ description: 'Password' })
  @IsString()
  @MinLength(6)
  password: string

  @ApiProperty({ description: 'Vehicle type', enum: ['MOTORCYCLE', 'CAR', 'TRUCK', 'BICYCLE'] })
  @IsEnum(['MOTORCYCLE', 'CAR', 'TRUCK', 'BICYCLE'])
  vehicleType: string

  @ApiPropertyOptional({ description: 'Vehicle model' })
  @IsString()
  @IsOptional()
  vehicleModel?: string

  @ApiPropertyOptional({ description: 'Vehicle plate number' })
  @IsString()
  @IsOptional()
  vehiclePlate?: string

  @ApiPropertyOptional({ description: 'Vehicle image URL' })
  @IsString()
  @IsOptional()
  vehicleImage?: string

  @ApiPropertyOptional({ description: 'Additional vehicle information' })
  @IsString()
  @IsOptional()
  vehicleInformation?: string
}

export class UpdateCaptainDto {
  @ApiPropertyOptional({ description: 'Full name' })
  @IsString()
  @IsOptional()
  fullName?: string

  @ApiPropertyOptional({ description: 'Phone number' })
  @IsString()
  @IsOptional()
  phone?: string

  @ApiPropertyOptional({ description: 'Email address' })
  @IsEmail()
  @IsOptional()
  email?: string

  @ApiPropertyOptional({ description: 'Address' })
  @IsString()
  @IsOptional()
  address?: string

  @ApiPropertyOptional({ description: 'Latitude coordinate' })
  @IsNumber()
  @IsOptional()
  latitude?: number

  @ApiPropertyOptional({ description: 'Longitude coordinate' })
  @IsNumber()
  @IsOptional()
  longitude?: number

  @ApiPropertyOptional({ description: 'Profile image URL' })
  @IsString()
  @IsOptional()
  profileImage?: string

  @ApiPropertyOptional({ description: 'Vehicle model' })
  @IsString()
  @IsOptional()
  vehicleModel?: string

  @ApiPropertyOptional({ description: 'Vehicle plate number' })
  @IsString()
  @IsOptional()
  vehiclePlate?: string

  @ApiPropertyOptional({ description: 'Vehicle image URL' })
  @IsString()
  @IsOptional()
  vehicleImage?: string

  @ApiPropertyOptional({ description: 'Additional vehicle information' })
  @IsString()
  @IsOptional()
  vehicleInformation?: string

  @ApiPropertyOptional({ description: 'Available status' })
  @IsBoolean()
  @IsOptional()
  available?: boolean

  @ApiPropertyOptional({ description: 'Commission rate (percentage)' })
  @IsNumber()
  @IsOptional()
  commissionRate?: number
}

export class ChangeCaptainPasswordDto {
  @ApiProperty({ description: 'Current password' })
  @IsString()
  oldPassword: string

  @ApiProperty({ description: 'New password' })
  @IsString()
  @MinLength(6)
  newPassword: string
}

export class FreezeCaptainDto {
  @ApiPropertyOptional({ description: 'Reason for freezing' })
  @IsString()
  @IsOptional()
  reason?: string

  @ApiPropertyOptional({ description: 'Freeze duration in days', default: 30 })
  @IsNumber()
  @IsOptional()
  duration?: number
}

export class CaptainStatusDto {
  @ApiProperty({ description: 'Status' })
  @IsEnum(['pending', 'approved', 'rejected', 'frozen', 'busy', 'offline'])
  status: string
}

export class CaptainLoginDto {
  @ApiProperty({ description: 'Phone number' })
  @IsString()
  phone: string

  @ApiProperty({ description: 'Password' })
  @IsString()
  password: string
}

export class SubscriptionPaymentDto {
  @ApiProperty({ description: 'Payment method', enum: ['Jawwal Pay', 'PalPay', 'Bank of Palestine'] })
  @IsEnum(['Jawwal Pay', 'PalPay', 'Bank of Palestine'])
  paymentMethod: string

  @ApiProperty({ description: 'Amount paid' })
  @IsNumber()
  amount: number

  @ApiProperty({ description: 'Receipt/transfer proof image URL' })
  @IsString()
  receiptImage: string

  @ApiPropertyOptional({ description: 'Sender name' })
  @IsString()
  @IsOptional()
  senderName?: string

  @ApiPropertyOptional({ description: 'Transaction date' })
  @IsString()
  @IsOptional()
  transactionDate?: string
}
