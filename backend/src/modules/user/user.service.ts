import { Injectable, Logger, BadRequestException, ConflictException, NotFoundException } from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import * as bcrypt from 'bcrypt'
import { User, UserRole, UserStatus } from './user.entity'
import { CreateUserDto, UpdateUserDto } from './dto/user.dto'
import { PaginationParams } from '@common/validators/pagination.validator'

@Injectable()
export class UserService {
  private readonly logger = new Logger(UserService.name)

  constructor(
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
  ) {}

  async register(createUserDto: CreateUserDto): Promise<User> {
    const existing = await this.userRepository.findOne({
      where: [{ phone: createUserDto.phone }, { nationalId: createUserDto.nationalId }],
    })

    if (existing) {
      throw new ConflictException('User with this phone or national ID already exists')
    }

    const hashedPassword = await bcrypt.hash(createUserDto.password, 10)

    const user = this.userRepository.create({
      ...createUserDto,
      password: hashedPassword,
      role: UserRole.CUSTOMER,
      status: UserStatus.PENDING,
      rating: 5.0,
    })

    return await this.userRepository.save(user)
  }

  async validateUser(phone: string, password: string): Promise<any> {
    const user = await this.userRepository.findOne({
      where: { phone },
      select: ['id', 'fullName', 'email', 'password', 'role', 'status', 'phone', 'rating', 'nationalId'],
    })

    if (!user) {
      return null
    }

    const isMatch = await bcrypt.compare(password, user.password)
    if (!isMatch) {
      return null
    }

    const { password: _, nationalId, ...result } = user
    return result
  }

  async findById(id: string): Promise<User> {
    const user = await this.userRepository.findOne({ where: { id } })
    if (!user) {
      throw new NotFoundException(`User with ID ${id} not found`)
    }
    return user
  }

  async updateProfile(userId: string, updateUserDto: UpdateUserDto): Promise<User> {
    const user = await this.findById(userId)
    Object.assign(user, updateUserDto)
    return await this.userRepository.save(user)
  }

  async changePassword(userId: string, oldPassword: string, newPassword: string): Promise<void> {
    const user = await this.findById(userId)

    if (!(await bcrypt.compare(oldPassword, user.password))) {
      throw new BadRequestException('Current password is incorrect')
    }

    user.password = await bcrypt.hash(newPassword, 10)
    await this.userRepository.save(user)
  }

  async freezeUser(userId: string, reason?: string, duration?: number): Promise<void> {
    const user = await this.findById(userId)

    if (user.status === UserStatus.FROZEN) {
      throw new BadRequestException('User is already frozen')
    }

    const freezeUntil = duration
      ? new Date(Date.now() + duration * 24 * 60 * 60 * 1000)
      : new Date(Date.now() + 30 * 24 * 60 * 60 * 1000)

    user.status = UserStatus.FROZEN
    user.frozenUntil = freezeUntil
    user.frozenReason = reason || null
    user.hasAppealed = false
    await this.userRepository.save(user)
  }

  async unfreezeUser(userId: string): Promise<void> {
    const user = await this.findById(userId)
    user.status = UserStatus.ACTIVE
    user.frozenUntil = null
    user.frozenReason = null
    await this.userRepository.save(user)
  }

  async updateStatus(userId: string, status: UserStatus): Promise<void> {
    const user = await this.findById(userId)
    user.status = status
    await this.userRepository.save(user)
  }

  async checkAverageRating(userId: string): Promise<{ shouldFreeze: boolean; currentRating: number }> {
    const user = await this.findById(userId)
    return {
      shouldFreeze: Number(user.averageRating) <= 2.0,
      currentRating: Number(user.averageRating),
    }
  }

  async approveAppeal(userId: string): Promise<void> {
    const user = await this.findById(userId)
    user.status = UserStatus.ACTIVE
    user.frozenUntil = null
    user.frozenReason = null
    user.hasAppealed = false
    user.appealReason = null
    await this.userRepository.save(user)
  }

  async findByPhone(phone: string): Promise<User | null> {
    return this.userRepository.findOne({ where: { phone } })
  }

  async findByNationalId(nationalId: string): Promise<User | null> {
    return this.userRepository.findOne({ where: { nationalId } })
  }

  async findByEmail(email: string): Promise<User | null> {
    return this.userRepository.findOne({ where: { email } })
  }

  async updateNotificationToken(userId: string, token: string, deviceId?: string): Promise<void> {
    await this.userRepository.update(userId, {
      notificationToken: token,
      deviceId: deviceId || null,
    })
  }

  async findAllPaginated(pagination: PaginationParams, filters?: any): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [users, total] = await this.userRepository.findAndCount({
      where: filters || {},
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      select: [
        'id', 'fullName', 'phone', 'email', 'role', 'status',
        'rating', 'totalOrders', 'averageRating', 'createdAt',
      ],
    })

    const totalPages = Math.ceil(total / limit)
    return {
      data: users,
      meta: { total, page, limit, totalPages, hasMore: page < totalPages },
    }
  }

  sanitize(user: User): Partial<User> {
    const { password, nationalIdImage, deviceId, ...rest } = user
    return rest
  }

  sanitizeMany(users: User[]): Partial<User>[] {
    return users.map((u) => this.sanitize(u))
  }

  async getStats(): Promise<any> {
    const total = await this.userRepository.count()
    const active = await this.userRepository.count({ where: { status: UserStatus.ACTIVE } })
    const frozen = await this.userRepository.count({ where: { status: UserStatus.FROZEN } })
    const pending = await this.userRepository.count({ where: { status: UserStatus.PENDING } })
    return { total, active, frozen, pending }
  }
}
