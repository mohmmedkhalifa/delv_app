import {
  Injectable,
  Logger,
  NotFoundException,
  BadRequestException,
} from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import { Subscription, SubscriptionStatus, PaymentMethod } from './subscription.entity'
import { Captain, CaptainStatus } from '@modules/captain/captain.entity'
import { CreateSubscriptionDto, ReviewSubscriptionDto } from './dto/subscription.dto'
import { PaginationParams } from '@common/validators/pagination.validator'

@Injectable()
export class SubscriptionService {
  private readonly logger = new Logger(SubscriptionService.name)

  constructor(
    @InjectRepository(Subscription)
    private readonly subscriptionRepository: Repository<Subscription>,
    @InjectRepository(Captain)
    private readonly captainRepository: Repository<Captain>,
  ) {}

  async createSubscription(createDto: CreateSubscriptionDto): Promise<Subscription> {
    const captain = await this.captainRepository.findOne({ where: { id: createDto.captainId } })
    if (!captain) {
      throw new NotFoundException('Captain not found')
    }

    const subscription = this.subscriptionRepository.create({
      ...createDto,
      paymentMethod: createDto.paymentMethod as PaymentMethod,
      status: SubscriptionStatus.PENDING,
    })

    return await this.subscriptionRepository.save(subscription)
  }

  async reviewSubscription(
    subscriptionId: string,
    reviewedBy: string,
    reviewDto: ReviewSubscriptionDto,
  ): Promise<void> {
    const subscription = await this.subscriptionRepository.findOne({
      where: { id: subscriptionId },
    })

    if (!subscription) {
      throw new NotFoundException('Subscription not found')
    }

    if (subscription.status !== SubscriptionStatus.PENDING) {
      throw new BadRequestException('Subscription has already been reviewed')
    }

    const captain = await this.captainRepository.findOne({ where: { id: subscription.captainId } })
    if (!captain) {
      throw new NotFoundException('Captain not found')
    }

    subscription.reviewedBy = reviewedBy
    subscription.reviewedAt = new Date()

    switch (reviewDto.decision) {
      case 'approved':
        subscription.status = SubscriptionStatus.APPROVED
        subscription.reviewNote = reviewDto.reviewNote || null
        captain.isSubscribed = true
        captain.subscriptionExpiresAt = new Date(Date.now() + 30 * 24 * 60 * 60 * 1000)
        captain.available = true
        captain.status = CaptainStatus.APPROVED
        break

      case 'rejected':
        subscription.status = SubscriptionStatus.REJECTED
        subscription.reviewNote = reviewDto.reviewNote || null
        break

      case 'pending_additional_info':
        subscription.status = SubscriptionStatus.PENDING_ADDITIONAL_INFO
        subscription.notes = reviewDto.additionalInfoRequested || null
        break

      default:
        throw new BadRequestException('Invalid review decision')
    }

    await this.subscriptionRepository.save(subscription)
    await this.captainRepository.save(captain)
  }

  async getSubscriptionRequests(pagination: PaginationParams, filters?: any): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [subscriptions, total] = await this.subscriptionRepository.findAndCount({
      where: filters || {},
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      relations: ['captain'],
    })

    return {
      data: subscriptions,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async getSubscriptionDetails(subscriptionId: string): Promise<Subscription> {
    const subscription = await this.subscriptionRepository.findOne({
      where: { id: subscriptionId },
      relations: ['captain'],
    })
    if (!subscription) {
      throw new NotFoundException('Subscription not found')
    }
    return subscription
  }

  async getSubscriptionHistory(captainId: string, pagination: PaginationParams): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [subscriptions, total] = await this.subscriptionRepository.findAndCount({
      where: { captainId },
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
    })

    return {
      data: subscriptions,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async checkSubscriptionStatus(captainId: string): Promise<any> {
    const captain = await this.captainRepository.findOne({ where: { id: captainId } })
    if (!captain) {
      throw new NotFoundException('Captain not found')
    }

    if (!captain.isSubscribed) {
      return { isSubscribed: false, needsRenewal: false }
    }

    const now = new Date()
    const isExpired = captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < now

    return {
      isSubscribed: !isExpired,
      needsRenewal: !!isExpired,
      expiresAt: captain.subscriptionExpiresAt,
    }
  }

  async hasActiveSubscription(captainId: string): Promise<boolean> {
    const captain = await this.captainRepository.findOne({ where: { id: captainId } })
    if (!captain || !captain.isSubscribed) return false
    return !(captain.subscriptionExpiresAt && new Date(captain.subscriptionExpiresAt) < new Date())
  }

  async getStats(): Promise<any> {
    const total = await this.subscriptionRepository.count()
    const approved = await this.subscriptionRepository.count({ where: { status: SubscriptionStatus.APPROVED } })
    const pending = await this.subscriptionRepository.count({ where: { status: SubscriptionStatus.PENDING } })
    const rejected = await this.subscriptionRepository.count({ where: { status: SubscriptionStatus.REJECTED } })

    const revenueResult = await this.subscriptionRepository
      .createQueryBuilder('sub')
      .where({ status: SubscriptionStatus.APPROVED })
      .select('COALESCE(SUM(sub.amount), 0)', 'total')
      .getRawOne()

    return {
      total, approved, pending, rejected,
      revenue: parseFloat(revenueResult.total) || 0,
    }
  }
}
