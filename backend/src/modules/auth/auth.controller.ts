import { Controller, Get } from '@nestjs/common'
import { ApiTags, ApiBearerAuth } from '@nestjs/swagger'
import { CurrentUser } from '@common/decorators/current-user.decorator'

@ApiTags('auth')
@Controller('auth')
export class AuthController {
  @Get('verify')
  @ApiBearerAuth('JWT')
  async verifyToken(@CurrentUser() user: any) {
    return { success: true, data: { valid: true, user } }
  }
}
