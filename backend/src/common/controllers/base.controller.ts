import { Logger, NotFoundException, ConflictException, InternalServerErrorException } from '@nestjs/common'
import { DataSource, Repository } from 'typeorm'

export abstract class BaseController {
  protected readonly logger = new Logger(BaseController.name)
  protected abstract entity: any
  protected abstract entityName: string
  protected db: DataSource

  constructor(db: DataSource) {
    this.db = db
  }

  protected getRepository(): Repository<any> {
    return this.db.getRepository(this.entity)
  }

  protected async findOneById(id: string): Promise<any> {
    const entity = await this.getRepository().findOne({ where: { id } })
    if (!entity) {
      throw new NotFoundException(`${this.entityName} with ID ${id} not found`)
    }
    return entity
  }

  protected async create(data: any): Promise<any> {
    try {
      const repo = this.getRepository()
      const entity = repo.create(data)
      return await repo.save(entity)
    } catch (error) {
      this.handleError(error)
    }
  }

  protected async updateEntity(id: string, data: any): Promise<any> {
    try {
      const entity = await this.findOneById(id)
      Object.assign(entity, data)
      return await this.getRepository().save(entity)
    } catch (error) {
      this.handleError(error)
    }
  }

  protected async delete(id: string): Promise<{ message: string }> {
    try {
      const entity = await this.findOneById(id)
      await this.getRepository().remove(entity)
      return { message: `${this.entityName} deleted successfully` }
    } catch (error) {
      this.handleError(error)
    }
  }

  protected async findAll(pagination?: any, filters?: any): Promise<any> {
    const { page = 1, limit = 10, sort = 'createdAt', order = 'DESC' } = pagination || {}
    const skip = (page - 1) * limit

    try {
      const [data, total] = await this.getRepository().findAndCount({
        skip,
        take: limit,
        order: { [sort]: order },
        where: filters || {},
      })

      const totalPages = Math.ceil(total / limit)
      return {
        data,
        meta: { total, page, limit, totalPages, hasMore: page < totalPages },
      }
    } catch (error) {
      this.handleError(error)
    }
  }

  protected handleError(error: any): never {
    if (error.code?.startsWith?.('23505')) {
      throw new ConflictException('Resource with these credentials already exists')
    }
    if (error.code === '23503') {
      throw new NotFoundException('Referenced resource not found')
    }
    this.logger.error('Database Error:', error)
    throw new InternalServerErrorException('An unexpected error occurred')
  }
}
