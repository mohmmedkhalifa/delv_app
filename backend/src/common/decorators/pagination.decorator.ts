import { createParamDecorator, ExecutionContext } from '@nestjs/common'

export const Pagination = createParamDecorator(
  (data: unknown, ctx: ExecutionContext) => {
    const request = ctx.switchToHttp().getRequest()
    const page = parseInt(request.query.page as string) || 1
    const limit = parseInt(request.query.limit as string) || 10
    const sort = request.query.sort || 'createdAt'
    const order = request.query.order || 'DESC'

    return {
      page: page > 0 ? page : 1,
      limit: limit > 0 && limit <= 100 ? limit : 10,
      sort,
      order: order === 'ASC' ? 'ASC' : 'DESC',
    }
  },
)
