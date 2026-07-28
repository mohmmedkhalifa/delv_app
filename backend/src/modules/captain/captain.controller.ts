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
import { CaptainService } from './captain.service'
import { SubscriptionService } from '@modules/subscription/subscription.service'
import {
  CreateCaptainDto,
  UpdateCaptainDto,
  ChangeCaptainPasswordDto,
  FreezeCaptainDto,
  CaptainLoginDto,
  SubscriptionPaymentDto,
} from './dto/captain.dto'
import { Roles } from '@common/decorators/roles.decorator'
import { Public } from '@common/decorators/public.decorator'
import { CurrentUser } from '@common/decorators/current-user.decorator'
import { Pagination } from '@common/decorators/pagination.decorator'

@ApiTags('captains')
@Controller('captains')
export class CaptainController {
  constructor(
    private readonly captainService: CaptainService,
    private readonly subscriptionService: SubscriptionService,
    private readonly jwtService: JwtService,
  ) {}

  @Public()
  @Post('register')
  @ApiOperation({ summary: 'Register a new captain' })
  async register(@Body() createCaptainDto: CreateCaptainDto) {
    const captain = await this.captainService.createCaptain(createCaptainDto)
    return {
      success: true,
      message: 'Captain registered successfully. Please wait for admin approval.',
      data: this.captainService.sanitize(captain),
    }
  }

  @Public()
  @Post('login')
  @ApiOperation({ summary: 'Captain login' })
  async login(@Body() credentials: CaptainLoginDto) {
    const captain = await this.captainService.validateCaptain(credentials.phone, credentials.password)

    if (!captain) {
      throw new UnauthorizedException('Invalid credentials')
    }

    if (captain.status !== 'approved') {
      throw new UnauthorizedException('Your account is not approved. Please wait for admin approval.')
    }

    if (!captain.isSubscribed) {
      throw new UnauthorizedException(
        'Please subscribe to use your account. Send payment receipt to activate subscription.',
      )
    }

    if (captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < new Date()) {
      throw new UnauthorizedException('Your subscription has expired. Please renew your subscription.')
    }

    const payload = {
      sub: captain.id,
      username: captain.fullName,
      email: captain.email,
      roles: ['captain'],
      type: 'captain',
      isActive: true,
    }

    const token = this.jwtService.sign(payload)

    return {
      success: true,
      message: 'Login successful',
      data: {
        accessToken: token,
        captain: {
          id: captain.id,
          fullName: captain.fullName,
          phone: captain.phone,
          email: captain.email,
          vehicleType: captain.vehicleType,
          vehicleModel: captain.vehicleModel,
          rating: captain.rating,
          commissionRate: captain.commissionRate,
        },
      },
    }
  }

  @Post('subscription/checkout')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get subscription checkout info' })
  async subscriptionCheckout() {
    return {
      success: true,
      message: 'Subscription checkout info',
      data: {
        amount: 10,
        currency: 'ILS',
        paymentMethods: ['Jawwal Pay', 'PalPay', 'Bank of Palestine'],
      },
    }
  }

  @Post('subscription/complete')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Submit subscription payment receipt' })
  async submitSubscriptionPayment(
    @CurrentUser() user: any,
    @Body() paymentData: SubscriptionPaymentDto,
  ) {
    const subscription = await this.subscriptionService.createSubscription({
      captainId: user.id,
      paymentMethod: paymentData.paymentMethod,
      amount: paymentData.amount,
      paymentProofImage: paymentData.receiptImage,
      senderName: paymentData.senderName,
      transactionDate: paymentData.transactionDate,
    })

    return {
      success: true,
      message: 'Subscription payment submitted successfully. Awaiting admin review.',
      data: subscription,
    }
  }

  @Get('me')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get current captain profile' })
  async getProfile(@CurrentUser() user: any) {
    const captain = await this.captainService.findById(user.id)
    return { success: true, data: this.captainService.sanitize(captain) }
  }

  @Patch('me')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Update current captain profile' })
  async updateProfile(
    @CurrentUser() user: any,
    @Body() updateDto: UpdateCaptainDto,
  ) {
    const captain = await this.captainService.updateProfile(user.id, updateDto)
    return {
      success: true,
      message: 'Profile updated successfully',
      data: this.captainService.sanitize(captain),
    }
  }

  @Post('change-password')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Change captain password' })
  async changePassword(
    @CurrentUser() user: any,
    @Body() changePasswordDto: ChangeCaptainPasswordDto,
  ) {
    await this.captainService.changePassword(user.id, changePasswordDto.oldPassword, changePasswordDto.newPassword)
    return { success: true, message: 'Password changed successfully' }
  }

  @Get()
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get all captains (admin only)' })
  async findAll(
    @Pagination() pagination: any,
    @Query('status') status?: string,
    @Query('vehicleType') vehicleType?: string,
    @Query('available') available?: string,
  ) {
    const filters: any = {}
    if (status) filters.status = status
    if (vehicleType) filters.vehicleType = vehicleType
    if (available !== undefined) filters.available = available === 'true'
    return await this.captainService.getAllCaptainsPaginated(pagination, filters)
  }

  @Get('active')
  @ApiBearerAuth('JWT')
  @Roles('customer', 'administrator')
  @ApiOperation({ summary: 'Get active available captains' })
  async getActive() {
    const captains = await this.captainService.getActiveCaptains()
    return { success: true, data: captains }
  }

  @Get('stats')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get captain stats' })
  async getStats(@CurrentUser() user: any) {
    return { success: true, data: await this.captainService.getCaptainStats(user.id) }
  }

  @Get(':id')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get captain by ID' })
  async findOne(@Param('id') id: string) {
    const captain = await this.captainService.findById(id)
    return { success: true, data: this.captainService.sanitize(captain) }
  }

  @Patch(':id/approve')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Approve captain (admin only)' })
  async approveCaptain(@Param('id') id: string) {
    await this.captainService.approveCaptain(id)
    return { success: true, message: 'Captain approved successfully' }
  }

  @Patch(':id/reject')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Reject captain (admin only)' })
  async rejectCaptain(
    @Param('id') id: string,
    @Body() body: { reason?: string },
  ) {
    await this.captainService.rejectCaptain(id, body.reason)
    return { success: true, message: 'Captain rejected successfully' }
  }

  @Patch(':id/freeze')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Freeze captain (admin only)' })
  async freezeCaptain(
    @Param('id') id: string,
    @Body() freezeDto: FreezeCaptainDto,
  ) {
    await this.captainService.freezeCaptain(id, freezeDto.reason, freezeDto.duration)
    return { success: true, message: 'Captain frozen successfully' }
  }

  @Patch(':id/unfreeze')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Unfreeze captain (admin only)' })
  async unfreezeCaptain(@Param('id') id: string) {
    await this.captainService.unfreezeCaptain(id)
    return { success: true, message: 'Captain unfrozen successfully' }
  }

  @Patch(':id/availability')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Toggle captain availability' })
  async toggleAvailability(
    @CurrentUser() user: any,
    @Param('id') id: string,
  ) {
    if (user.id !== id && !user.roles?.includes('administrator')) {
      throw new BadRequestException('You can only toggle your own availability')
    }
    await this.captainService.toggleAvailability(id)
    return { success: true, message: 'Availability updated successfully' }
  }
}
