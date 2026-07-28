import { SwaggerModule, DocumentBuilder } from '@nestjs/swagger'
import { INestApplication } from '@nestjs/common'

export function configureSwagger(app: INestApplication) {
  const config = new DocumentBuilder()
    .setTitle('Delv Platform API')
    .setDescription('Decentralized Delivery Platform Backend API Documentation')
    .setVersion('1.0')
    .addBearerAuth(
      {
        type: 'http',
        scheme: 'bearer',
        bearerFormat: 'JWT',
        name: 'JWT',
        description: 'Enter JWT token',
        in: 'header',
      },
      'JWT',
    )
    .addTag('auth', 'Authentication endpoints')
    .addTag('users', 'User management endpoints')
    .addTag('captains', 'Captain management endpoints')
    .addTag('subscriptions', 'Subscription management endpoints')
    .addTag('orders', 'Order management endpoints')
    .addTag('deliveries', 'Delivery management endpoints')
    .addTag('chats', 'Chat system endpoints')
    .addTag('complaints', 'Complaint system endpoints')
    .addTag('notifications', 'Notification system endpoints')
    .addTag('admins', 'Admin management endpoints')
    .addServer('http://localhost:3000', 'Development')
    .addServer('https://api.delvplatform.com', 'Production')
    .addServer('http://localhost:3000/api/v1', 'API v1')
    .addTag('maps', 'Maps and geolocation endpoints')
    .setExternalDoc('PDF Documentation', '/api/docs.json')
    .build()

  const document = SwaggerModule.createDocument(app, config)
  SwaggerModule.setup('api', app, document, {
    swaggerOptions: {
      persistAuthorization: true,
      filter: true,
      showRequestDuration: true,
      docExpansion: 'none',
      tagsSorter: 'alpha',
      operationsSorter: 'alpha',
    },
    customSiteTitle: 'Delv Platform API Documentation',
  })

  console.log('📚 Swagger documentation available at: /api')
}

export default configureSwagger