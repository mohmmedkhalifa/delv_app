import { Injectable, CanActivate, ExecutionContext, ForbiddenException } from '@nestjs/common'
import { Reflector } from '@nestjs/core'

@Injectable()
export class RolesResourceGuard implements CanActivate {
  constructor(private reflector: Reflector) {}

  async canActivate(context: ExecutionContext): Promise<boolean> {
    const request = context.switchToHttp().getRequest()
    const userId = request.user?.id

    if (!userId) {
      throw new ForbiddenException('User not authenticated')
    }

    if (request.user?.roles?.includes('admin')) {
      return true
    }

    const resourceId = request.params.id
    if (resourceId && resourceId !== userId) {
      throw new ForbiddenException('You can only access your own resources')
    }

    return true
  }
}
