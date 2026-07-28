import {
  Body,
  Controller,
  Get,
  Post,
  Patch,
  Param,
  Query,
} from '@nestjs/common'
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
} from '@nestjs/swagger'
import { SubscriptionService } from './subscription.service'
import { CreateSubscriptionDto, ReviewSubscriptionDto } from './dto/subscription.dto'
import { Roles } from '@common/decorators/roles.decorator'
import { CurrentUser } from '@common/decorators/current-user.decorator'
import { Pagination } from '@common/decorators/pagination.decorator'

@ApiTags('subscriptions')
@Controller('subscriptions')
export class SubscriptionController {
  constructor(private readonly subscriptionService: SubscriptionService) {}

  @Post()
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Submit subscription payment (captain)' })
  async createSubscription(
    @Body() createSubscriptionDto: CreateSubscriptionDto,
    @CurrentUser() user: any,
  ) {
    const result = await this.subscriptionService.createSubscription({
      ...createSubscriptionDto,
      captainId: user.id,
    })
    return {
      success: true,
      message: 'Subscription payment request submitted successfully',
      data: result,
    }
  }

  @Get()
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get all subscription requests (admin)' })
  async getAll(
    @Pagination() pagination: any,
    @Query('status') status?: string,
  ) {
    const filters = status ? { status } : {}
    return await this.subscriptionService.getSubscriptionRequests(pagination, filters)
  }

  @Get('stats')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get subscription statistics (admin)' })
  async getStats() {
    return {
      success: true,
      data: await this.subscriptionService.getStats(),
    }
  }

  @Get('captain/:captainId/history')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get captain subscription history' })
  async getCaptainHistory(
    @Param('captainId') captainId: string,
    @Pagination() pagination: any,
  ) {
    return await this.subscriptionService.getSubscriptionHistory(captainId, pagination)
  }

  @Get('captain/:captainId/status')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Check captain subscription status' })
  async getCaptainStatus(@Param('captainId') captainId: string) {
    return {
      success: true,
      data: await this.subscriptionService.checkSubscriptionStatus(captainId),
    }
  }

  @Get(':id')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get subscription details (admin)' })
  async getDetails(@Param('id') id: string) {
    return {
      success: true,
      data: await this.subscriptionService.getSubscriptionDetails(id),
    }
  }

  @Patch(':id/review')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Review subscription request (admin)' })
  async reviewSubscription(
    @Param('id') id: string,
    @Body() reviewDto: ReviewSubscriptionDto,
    @CurrentUser() user: any,
  ) {
    await this.subscriptionService.reviewSubscription(id, user.id, reviewDto)
    return { success: true, message: 'Subscription reviewed successfully' }
  }
}
