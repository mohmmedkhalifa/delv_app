import { TypeOrmModuleOptions } from '@nestjs/typeorm'
import { ConfigService } from '@nestjs/config'

export const databaseConfig = (configService: ConfigService): TypeOrmModuleOptions => ({
  type: 'postgres',
  host: configService.get<string>('DATABASE_HOST', 'localhost'),
  port: configService.get<number>('DATABASE_PORT', 5432),
  username: configService.get<string>('DATABASE_USERNAME', 'postgres'),
  password: configService.get<string>('DATABASE_PASSWORD', 'postgres'),
  database: configService.get<string>('DATABASE_NAME', 'delv_platform_db'),
  entities: ['src/**/*.{entity,entity-entity}.ts'],
  synchronize: configService.get<string>('NODE_ENV') === 'development',
  logging: configService.get<string>('LOG_LEVEL') === 'debug',
  ssl:
    configService.get<string>('DATABASE_SSL') === 'true' ||
    configService.get<string>('NODE_ENV') !== 'development' ||
    (configService.get<string>('DATABASE_HOST') || '').includes('supabase')
      ? {
          rejectUnauthorized: false,
        }
      : false,
  poolSize: 20,
  extra: {
    max: 20,
    idleTimeoutMillis: 30000,
    connectionTimeoutMillis: 10000,
  },
})