import { Module } from '@nestjs/common'
import { JwtModule } from '@nestjs/jwt'
import { TypeOrmModule } from '@nestjs/typeorm'
import { ConfigModule, ConfigService } from '@nestjs/config'
import { CaptainController } from './captain.controller'
import { CaptainService } from './captain.service'
import { Captain } from './captain.entity'
import { SubscriptionModule } from '@modules/subscription/subscription.module'

@Module({
  imports: [
    TypeOrmModule.forFeature([Captain]),
    SubscriptionModule,
    JwtModule.registerAsync({
      imports: [ConfigModule],
      useFactory: (configService: ConfigService) => ({
        secret: configService.get<string>('JWT_SECRET'),
        signOptions: { expiresIn: configService.get<string>('JWT_EXPIRATION', '7d') } as any,
      }),
      inject: [ConfigService],
    }),
  ],
  controllers: [CaptainController],
  providers: [CaptainService],
  exports: [CaptainService, JwtModule],
})
export class CaptainModule {}
