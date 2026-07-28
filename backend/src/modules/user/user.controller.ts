import {
  Body,
  Controller,
  Get,
  Patch,
  Post,
  Param,
  Query,
  BadRequestException,
  UnauthorizedException,
} from '@nestjs/common'
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
} from '@nestjs/swagger'
import { JwtService } from '@nestjs/jwt'
import { UserService } from './user.service'
import {
  CreateUserDto,
  UpdateUserDto,
  ChangePasswordDto,
  FreezeUserDto,
  UserStatusDto,
  AppealUserDto,
  LoginDto,
} from './dto/user.dto'
import { Roles } from '@common/decorators/roles.decorator'
import { Public } from '@common/decorators/public.decorator'
import { CurrentUser } from '@common/decorators/current-user.decorator'
import { Pagination } from '@common/decorators/pagination.decorator'

@ApiTags('users')
@Controller('users')
export class UserController {
  constructor(
    private readonly userService: UserService,
    private readonly jwtService: JwtService,
  ) {}

  @Public()
  @Post('register')
  @ApiOperation({ summary: 'Register a new customer' })
  async register(@Body() createUserDto: CreateUserDto) {
    const user = await this.userService.register(createUserDto)
    return {
      success: true,
      message: 'User registered successfully. Please wait for admin approval.',
      data: this.userService.sanitize(user),
    }
  }

  @Public()
  @Post('login')
  @ApiOperation({ summary: 'User login' })
  async login(@Body() credentials: LoginDto) {
    const user = await this.userService.validateUser(credentials.phone, credentials.password)

    if (!user) {
      throw new UnauthorizedException('Invalid credentials')
    }

    if (user.status !== 'active') {
      throw new UnauthorizedException('Your account is not active. Please wait for approval or contact support.')
    }

    const payload = {
      sub: user.id,
      username: user.fullName,
      email: user.email,
      roles: [user.role],
      type: 'customer',
      isActive: true,
    }

    const token = this.jwtService.sign(payload)

    return {
      success: true,
      message: 'Login successful',
      data: {
        accessToken: token,
        user: {
          id: user.id,
          fullName: user.fullName,
          phone: user.phone,
          email: user.email,
          role: user.role,
          rating: user.rating,
        },
      },
    }
  }

  @Get('me')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get current user profile' })
  async getProfile(@CurrentUser() user: any) {
    const profile = await this.userService.findById(user.id)
    return {
      success: true,
      data: this.userService.sanitize(profile),
    }
  }

  @Patch('me')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Update current user profile' })
  async updateProfile(
    @CurrentUser() user: any,
    @Body() updateDto: UpdateUserDto,
  ) {
    const updated = await this.userService.updateProfile(user.id, updateDto)
    return {
      success: true,
      message: 'Profile updated successfully',
      data: this.userService.sanitize(updated),
    }
  }

  @Post('change-password')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Change user password' })
  async changePassword(
    @CurrentUser() user: any,
    @Body() changePasswordDto: ChangePasswordDto,
  ) {
    await this.userService.changePassword(user.id, changePasswordDto.oldPassword, changePasswordDto.newPassword)
    return { success: true, message: 'Password changed successfully' }
  }

  @Get()
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get all users (admin only)' })
  async findAll(
    @Pagination() pagination: any,
    @Query('status') status?: string,
    @Query('role') role?: string,
  ) {
    const filters: any = {}
    if (status) filters.status = status
    if (role) filters.role = role
    return await this.userService.findAllPaginated(pagination, filters)
  }

  @Get(':id')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get user by ID' })
  async findOne(@Param('id') id: string) {
    const user = await this.userService.findById(id)
    return { success: true, data: this.userService.sanitize(user) }
  }

  @Patch(':id/freeze')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Freeze user account (admin only)' })
  async freezeUser(
    @Param('id') id: string,
    @Body() freezeDto: FreezeUserDto,
  ) {
    await this.userService.freezeUser(id, freezeDto.reason, freezeDto.duration)
    return { success: true, message: 'User frozen successfully' }
  }

  @Patch(':id/unfreeze')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Unfreeze user account (admin only)' })
  async unfreezeUser(@Param('id') id: string) {
    await this.userService.unfreezeUser(id)
    return { success: true, message: 'User unfrozen successfully' }
  }

  @Patch(':id/status')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Update user status (admin only)' })
  async updateUserStatus(
    @Param('id') id: string,
    @Body() statusDto: UserStatusDto,
  ) {
    await this.userService.updateStatus(id, statusDto.status as any)
    return { success: true, message: 'User status updated successfully' }
  }

  @Post(':id/appeal')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Submit appeal for frozen account' })
  async submitAppeal(
    @CurrentUser() user: any,
    @Param('id') id: string,
    @Body() appealDto: AppealUserDto,
  ) {
    if (user.id !== id && !user.roles?.includes('administrator')) {
      throw new BadRequestException('You can only appeal for your own account')
    }
    const u = await this.userService.findById(id)
    u.hasAppealed = true
    u.appealReason = appealDto.reason
    await this.userService.updateProfile(id, { hasAppealed: true, appealReason: appealDto.reason } as any)
    return { success: true, message: 'Appeal submitted successfully. Admin will review your request.' }
  }
}
