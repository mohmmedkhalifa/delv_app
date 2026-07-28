import {
  IsString,
  IsOptional,
  MinLength,
  MaxLength,
  IsEnum,
  IsNumber,
  IsEmail,
  ValidateIf,
} from 'class-validator'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger'

export class CreateUserDto {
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

  @ApiPropertyOptional({ description: 'National ID image URL or base64' })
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

  @ApiPropertyOptional({ description: 'Profile image URL or base64' })
  @IsString()
  @IsOptional()
  profileImage?: string

  @ApiProperty({ description: 'Password' })
  @IsString()
  @MinLength(6)
  password: string
}

export class UpdateUserDto {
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

  @ApiPropertyOptional({ description: 'Profile image URL or base64' })
  @IsString()
  @IsOptional()
  profileImage?: string
}

export class ChangePasswordDto {
  @ApiProperty({ description: 'Current password' })
  @IsString()
  oldPassword: string

  @ApiProperty({ description: 'New password' })
  @IsString()
  @MinLength(6)
  newPassword: string
}

export class FreezeUserDto {
  @ApiPropertyOptional({ description: 'Reason for freezing' })
  @IsString()
  @IsOptional()
  reason?: string

  @ApiPropertyOptional({ description: 'Freeze duration in days', default: 30 })
  @IsNumber()
  @IsOptional()
  duration?: number
}

export class UserStatusDto {
  @ApiProperty({ description: 'Status' })
  @IsEnum(['pending', 'active', 'frozen', 'rejected'])
  status: string
}

export class AppealUserDto {
  @ApiProperty({ description: 'Reason for appeal' })
  @IsString()
  reason: string
}

export class LoginDto {
  @ApiProperty({ description: 'Phone number' })
  @IsString()
  phone: string

  @ApiProperty({ description: 'Password' })
  @IsString()
  password: string
}
