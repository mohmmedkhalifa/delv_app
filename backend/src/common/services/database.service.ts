import { Injectable, Logger } from '@nestjs/common'
import { Repository, DeepPartial, EntityNotFoundError } from 'typeorm'

@Injectable()
export class DatabaseService<T> {
  protected readonly logger = new Logger(DatabaseService.name)

  constructor(protected readonly repository: Repository<T>) {}

  async create(createDto: DeepPartial<T>): Promise<T> {
    try {
      const entity = this.repository.create(createDto)
      return await this.repository.save(entity)
    } catch (error) {
      this.handleError(error)
    }
  }

  async createMany(items: DeepPartial<T>[]): Promise<T[]> {
    try {
      const entities = this.repository.create(items)
      return await this.repository.save(entities)
    } catch (error) {
      this.handleError(error)
    }
  }

  async findAll(findOptions?: any): Promise<T[]> {
    try {
      return await this.repository.find(findOptions)
    } catch (error) {
      this.handleError(error)
    }
  }

  async findOneById(id: string): Promise<T> {
    try {
      const entity = await this.repository.findOne({ where: { id } as any })
      if (!entity) {
        throw new EntityNotFoundError(this.repository.target, { id })
      }
      return entity
    } catch (error) {
      this.handleError(error)
    }
  }

  async findOne(findOptions: any): Promise<T | null> {
    try {
      return await this.repository.findOne(findOptions)
    } catch (error) {
      this.handleError(error)
    }
  }

  async update(id: string, updateDto: DeepPartial<T>): Promise<T> {
    try {
      const entity = await this.findOneById(id)
      Object.assign(entity, updateDto)
      return await this.repository.save(entity)
    } catch (error) {
      this.handleError(error)
    }
  }

  async remove(id: string): Promise<void> {
    try {
      const entity = await this.findOneById(id)
      await this.repository.remove(entity)
    } catch (error) {
      this.handleError(error)
    }
  }

  async updateStatus(id: string, status: string): Promise<T> {
    try {
      const entity = await this.findOneById(id)
      Object.assign(entity, { status })
      return await this.repository.save(entity)
    } catch (error) {
      this.handleError(error)
    }
  }

  async count(filters?: any): Promise<number> {
    try {
      return await this.repository.count({ where: filters || {} })
    } catch (error) {
      this.handleError(error)
    }
  }

  async updateMany(updates: any[]): Promise<void> {
    try {
      await this.repository.save(updates)
    } catch (error) {
      this.handleError(error)
    }
  }

  protected handleError(error: any): never {
    if (error instanceof EntityNotFoundError) {
      throw error
    }
    if (error.code?.startsWith?.('23505')) {
      throw new Error('Resource already exists')
    }
    if (error.code === '23503') {
      throw new Error('Referenced entity not found')
    }
    this.logger.error('Database error:', error)
    throw new Error('Database operation failed')
  }
}
