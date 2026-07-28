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
import { ComplaintService } from './complaint.service'
import { CreateComplaintDto, ReviewComplaintDto } from './dto/complaint.dto'
import { Roles } from '@common/decorators/roles.decorator'
import { CurrentUser } from '@common/decorators/current-user.decorator'
import { Pagination } from '@common/decorators/pagination.decorator'

@ApiTags('complaints')
@Controller('complaints')
export class ComplaintController {
  constructor(private readonly complaintService: ComplaintService) {}

  @Post()
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Submit a complaint' })
  async createComplaint(
    @CurrentUser() user: any,
    @Body() dto: CreateComplaintDto,
  ) {
    const complaint = await this.complaintService.createComplaint(user.id, user.type, dto)
    return { success: true, message: 'Complaint submitted successfully', data: complaint }
  }

  @Get()
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get all complaints (admin)' })
  async findAll(
    @Pagination() pagination: any,
    @Query('status') status?: string,
    @Query('category') category?: string,
  ) {
    const filters: any = {}
    if (status) filters.status = status
    if (category) filters.category = category
    return await this.complaintService.findAll(pagination, filters)
  }

  @Get('stats')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Get complaint statistics (admin)' })
  async getStats() {
    return { success: true, data: await this.complaintService.getStats() }
  }

  @Get('my-complaints')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get my complaints' })
  async findMyComplaints(
    @CurrentUser() user: any,
    @Pagination() pagination: any,
  ) {
    return await this.complaintService.findByUser(user.id, pagination)
  }

  @Get(':id')
  @ApiBearerAuth('JWT')
  @ApiOperation({ summary: 'Get complaint by ID' })
  async findById(@Param('id') id: string) {
    return { success: true, data: await this.complaintService.findById(id) }
  }

  @Patch(':id/review')
  @ApiBearerAuth('JWT')
  @Roles('administrator')
  @ApiOperation({ summary: 'Review a complaint (admin)' })
  async reviewComplaint(
    @Param('id') id: string,
    @Body() dto: ReviewComplaintDto,
    @CurrentUser() user: any,
  ) {
    const complaint = await this.complaintService.reviewComplaint(id, user.id, dto)
    return { success: true, message: 'Complaint reviewed successfully', data: complaint }
  }
}
