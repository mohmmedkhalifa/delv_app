import { Injectable, Logger, NotFoundException } from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import { Complaint, ComplaintStatus, ComplaintCategory } from './complaint.entity'
import { CreateComplaintDto, ReviewComplaintDto } from './dto/complaint.dto'
import { PaginationParams } from '@common/validators/pagination.validator'

@Injectable()
export class ComplaintService {
  private readonly logger = new Logger(ComplaintService.name)

  constructor(
    @InjectRepository(Complaint)
    private readonly complaintRepository: Repository<Complaint>,
  ) {}

  async createComplaint(complainantId: string, complainantType: string, dto: CreateComplaintDto): Promise<Complaint> {
    const complaint = this.complaintRepository.create({
      complainantId,
      complainantType,
      category: dto.category as ComplaintCategory,
      title: dto.title,
      description: dto.description,
      evidence: dto.evidence || null,
      captainId: dto.captainId || null,
      orderId: dto.orderId || null,
      status: ComplaintStatus.PENDING,
    })

    return await this.complaintRepository.save(complaint)
  }

  async findAll(pagination: PaginationParams, filters?: any): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [complaints, total] = await this.complaintRepository.findAndCount({
      where: filters || {},
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
      relations: ['complainant', 'captain', 'order'],
    })

    return {
      data: complaints,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async findById(id: string): Promise<Complaint> {
    const complaint = await this.complaintRepository.findOne({
      where: { id },
      relations: ['complainant', 'captain', 'order'],
    })
    if (!complaint) {
      throw new NotFoundException('Complaint not found')
    }
    return complaint
  }

  async reviewComplaint(id: string, resolvedBy: string, dto: ReviewComplaintDto): Promise<Complaint> {
    const complaint = await this.findById(id)
    complaint.status = dto.status as ComplaintStatus
    complaint.resolutionNotes = dto.resolutionNotes
    complaint.resolvedBy = resolvedBy
    complaint.resolutionDate = new Date()
    return await this.complaintRepository.save(complaint)
  }

  async findByUser(userId: string, pagination: PaginationParams): Promise<any> {
    const { page, limit, sort, order } = pagination
    const [complaints, total] = await this.complaintRepository.findAndCount({
      where: { complainantId: userId },
      skip: (page - 1) * limit,
      take: limit,
      order: { [sort]: order },
    })

    return {
      data: complaints,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
        hasMore: page < Math.ceil(total / limit),
      },
    }
  }

  async getStats(): Promise<any> {
    const total = await this.complaintRepository.count()
    const pending = await this.complaintRepository.count({ where: { status: ComplaintStatus.PENDING } })
    const inReview = await this.complaintRepository.count({ where: { status: ComplaintStatus.IN_REVIEW } })
    const resolved = await this.complaintRepository.count({ where: { status: ComplaintStatus.RESOLVED } })
    const closed = await this.complaintRepository.count({ where: { status: ComplaintStatus.CLOSED } })

    const byCategory = await this.complaintRepository
      .createQueryBuilder('complaint')
      .select('complaint.category', 'category')
      .addSelect('COUNT(*)', 'count')
      .groupBy('complaint.category')
      .getRawMany()

    return { total, pending, inReview, resolved, closed, byCategory }
  }
}
