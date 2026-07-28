"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.databaseConfig = void 0;
var databaseConfig = function (configService) { return ({
    type: 'postgres',
    host: configService.get('DATABASE_HOST', 'localhost'),
    port: configService.get('DATABASE_PORT', 5432),
    username: configService.get('DATABASE_USERNAME', 'postgres'),
    password: configService.get('DATABASE_PASSWORD', 'postgres'),
    database: configService.get('DATABASE_NAME', 'delv_platform_db'),
    entities: ['src/**/*.{entity,entity-entity}.ts'],
    synchronize: configService.get('NODE_ENV') === 'development',
    logging: configService.get('LOG_LEVEL') === 'debug',
    ssl: configService.get('NODE_ENV') !== 'development'
        ? {
            rejectUnauthorized: false,
        }
        : false,
    poolSize: 20,
    extra: {
        max: 20,
        idleTimeoutMillis: 30000,
        connectionTimeoutMillis: 2000,
    },
}); };
exports.databaseConfig = databaseConfig;
