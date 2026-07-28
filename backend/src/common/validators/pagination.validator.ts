import { createParamDecorator, ExecutionContext } from '@nestjs/common'

export interface PaginationParams {
  page: number
  limit: number
  sort: string
  order: 'ASC' | 'DESC'
}

export const PaginationParams = createParamDecorator(
  (data: unknown, ctx: ExecutionContext): PaginationParams => {
    const request = ctx.switchToHttp().getRequest()
    const page = parseInt(request.query.page as string) || 1
    const limit = parseInt(request.query.limit as string) || 10
    const sort = request.query.sort || 'createdAt'
    const order = request.query.order || 'DESC'

    return {
      page: Math.max(1, page),
      limit: Math.max(1, Math.min(limit, 100)),
      sort,
      order: order === 'ASC' ? 'ASC' : 'DESC',
    }
  },
)
