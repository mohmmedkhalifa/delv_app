import {
  Injectable,
  Logger,
  NotFoundException,
  BadRequestException,
  ConflictException,
} from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import * as bcrypt from 'bcrypt'
import { Captain, CaptainStatus, VehicleType } from './captain.entity'
import { CreateCaptainDto, UpdateCaptainDto } from './dto/captain.dto'
import { PaginationParams } from '@common/validators/pagination.validator'
import { SubscriptionService } from '@modules/subscription/subscription.service'

@Injectable()
export class CaptainService {
  private readonly logger = new Logger(Captain.name)

  constructor(
    @InjectRepository(Captain)
    private readonly captainRepository: Repository<Captain>,
  ) {}

  async createCaptain(createCaptainDto: CreateCaptainDto): Promise<Captain> {
    const existing = await this.captainRepository.findOne({
      where: [{ phone: createCaptainDto.phone }, { nationalId: createCaptainDto.nationalId }],
    })

    if (existing) {
      throw new ConflictException('Captain with this phone or national ID already exists')
    }

    const hashedPassword = await bcrypt.hash(createCaptainDto.password, 10)

    const captain = this.captainRepository.create({
      ...createCaptainDto,
      password: hashedPassword,
      vehicleType: createCaptainDto.vehicleType as VehicleType,
      status: CaptainStatus.PENDING,
      available: false,
      rating: 5.0,
      commissionRate: 15.0,
    })

    return await this.captainRepository.save(captain)
  }

  async validateCaptain(phone: string, password: string): Promise<any> {
    const captain = await this.captainRepository.findOne({
      where: { phone },
      select: ['id', 'fullName', 'phone', 'email', 'password', 'status', 'isSubscribed', 'subscriptionExpiresAt', 'rating', 'vehicleType', 'vehicleModel', 'commissionRate'],
    })

    if (!captain) {
      return null
    }

    const isMatch = await bcrypt.compare(password, captain.password)
    if (!isMatch) {
      return null
    }

    const { password: _, ...result } = captain
    return result
  }

  async findById(captainId: string): Promise<Captain> {
    const captain = await this.captainRepository.findOne({ where: { id: captainId } })
    if (!captain) {
      throw new NotFoundException(`Captain with ID ${captainId} not found`)
    }
    return captain
  }

  async updateProfile(captainId: string, updateDto: UpdateCaptainDto): Promise<Captain> {
    const captain = await this.findById(captainId)
    Object.assign(captain, updateDto)
    return await this.captainRepository.save(captain)
  }

  async changePassword(captainId: string, oldPassword: string, newPassword: string): Promise<void> {
    const captain = await this.findById(captainId)
    if (!(await bcrypt.compare(oldPassword, captain.password))) {
      throw new BadRequestException('Current password is incorrect')
    }
    captain.password = await bcrypt.hash(newPassword, 10)
    await this.captainRepository.save(captain)
  }

  async approveCaptain(captainId: string): Promise<void> {
    const captain = await this.findById(captainId)
    captain.status = CaptainStatus.APPROVED
    await this.captainRepository.save(captain)
  }

  async rejectCaptain(captainId: string, reason?: string): Promise<void> {
    const captain = await this.findById(captainId)
    captain.status = CaptainStatus.REJECTED
    captain.frozenReason = reason || null
    await this.captainRepository.save(captain)
  }

  async freezeCaptain(captainId: string, reason?: string, duration?: number): Promise<void> {
    const captain = await this.findById(captainId)
    if (captain.status === CaptainStatus.FROZEN) {
      throw new BadRequestException('Captain is already frozen')
    }
    const freezeUntil = duration
      ? new Date(Date.now() + duration * 24 * 60 * 60 * 1000)
      : new Date(Date.now() + 30 * 24 * 60 * 60 * 1000)
    captain.status = CaptainStatus.FROZEN
    captain.frozenUntil = freezeUntil
    captain.frozenReason = reason || null
    captain.available = false
    await this.captainRepository.save(captain)
  }

  async unfreezeCaptain(captainId: string): Promise<void> {
    const captain = await this.findById(captainId)
    captain.status = CaptainStatus.APPROVED
    captain.frozenUntil = null
    captain.frozenReason = null
    await this.captainRepository.save(captain)
  }

  async toggleAvailability(captainId: string): Promise<void> {
    const captain = await this.findById(captainId)
    captain.available = !captain.available
    if (captain.available && captain.status === CaptainStatus.BUSY) {
      captain.status = CaptainStatus.APPROVED
    }
    await this.captainRepository.save(captain)
  }

  async updateLocation(captainId: string, lat: number, lng: number, address?: string): Promise<void> {
    await this.captainRepository.update(captainId, {
      latitude: lat,
      longitude: lng,
      address: address || undefined,
    })
  }

  async checkAverageRating(captainId: string): Promise<{ shouldFreeze: boolean; currentRating: number }> {
    const captain = await this.findById(captainId)
    return {
      shouldFreeze: Number(captain.averageRating) <= 2.0,
      currentRating: Number(captain.averageRating),
    }
  }

  async subscriptionExpiryCheck(captainId: string): Promise<boolean> {
    const captain = await this.findById(captainId)
    if (!captain.isSubscribed || !captain.subscriptionExpiresAt) return false
    return new Date(captain.subscriptionExpiresAt) < new Date()
  }

  async findByPhone(phone: string): Promise<Captain | null> {
    return this.captainRepository.findOne({ where: { phone } })
  }

  async findByNationalId(nationalId: string): Promise<Captain | null> {
    return this.captainRepository.findOne({ where: { nationalId } })
  }

  async getAllCaptainsPaginated(pagination: PaginationParams, filters?: any): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [captains, total] = await this.captainRepository.findAndCount({
      where: filters || {},
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      select: [
        'id', 'fullName', 'phone', 'email', 'vehicleType', 'vehicleModel',
        'status', 'available', 'rating', 'totalOrders', 'completedOrders',
        'commissionRate', 'isSubscribed', 'subscriptionExpiresAt', 'createdAt',
      ],
    })

    const totalPages = Math.ceil(total / limit)
    return {
      data: captains,
      meta: { total, page, limit, totalPages, hasMore: page < totalPages },
    }
  }

  async getActiveCaptains(filter?: any): Promise<Captain[]> {
    return this.captainRepository.find({
      where: {
        status: CaptainStatus.APPROVED,
        available: true,
        isSubscribed: true,
        ...filter,
      },
      select: [
        'id', 'fullName', 'phone', 'vehicleType', 'vehicleModel',
        'latitude', 'longitude', 'rating', 'commissionRate',
      ],
      order: { rating: 'DESC' },
    })
  }

  async getCaptainStats(captainId: string): Promise<any> {
    const captain = await this.findById(captainId)
    return {
      id: captain.id,
      fullName: captain.fullName,
      totalOrders: captain.totalOrders,
      completedOrders: captain.completedOrders,
      rating: Number(captain.rating),
      averageRating: Number(captain.averageRating),
      commissionRate: Number(captain.commissionRate),
      isSubscribed: captain.isSubscribed,
      subscriptionExpiresAt: captain.subscriptionExpiresAt,
    }
  }

  async getAdminStats(): Promise<any> {
    const total = await this.captainRepository.count()
    const approved = await this.captainRepository.count({ where: { status: CaptainStatus.APPROVED } })
    const pending = await this.captainRepository.count({ where: { status: CaptainStatus.PENDING } })
    const frozen = await this.captainRepository.count({ where: { status: CaptainStatus.FROZEN } })
    const active = await this.captainRepository.count({ where: { status: CaptainStatus.APPROVED, available: true } })
    const subscribed = await this.captainRepository.count({ where: { isSubscribed: true } })
    return { total, approved, pending, frozen, active, subscribed }
  }

  sanitize(captain: Captain): Partial<Captain> {
    const { password, nationalIdImage, deviceId, ...rest } = captain
    return rest
  }

  sanitizeMany(captains: Captain[]): Partial<Captain>[] {
    return captains.map((c) => this.sanitize(c))
  }
}
