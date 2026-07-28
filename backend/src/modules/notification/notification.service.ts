import { Injectable, Logger } from '@nestjs/common'
import { InjectRepository } from '@nestjs/typeorm'
import { Repository } from 'typeorm'
import { Notification } from './notification.entity'
import { User } from '@modules/user/user.entity'
import { Captain } from '@modules/captain/captain.entity'

@Injectable()
export class NotificationService {
  private readonly logger = new Logger(NotificationService.name)

  constructor(
    @InjectRepository(Notification)
    private readonly notificationRepository: Repository<Notification>,
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
    @InjectRepository(Captain)
    private readonly captainRepository: Repository<Captain>,
  ) {}

  async sendToUser(userId: string, type: string, title: string, body: string, data?: any): Promise<Notification> {
    const notification = this.notificationRepository.create({
      userId,
      userType: 'user',
      type: type as any,
      title,
      body,
      data,
    })

    const saved = await this.notificationRepository.save(notification)

    const user = await this.userRepository.findOne({ where: { id: userId } })
    if (user?.notificationToken) {
      await this.sendFcmNotification(user.notificationToken, title, body, data)
    }

    return saved
  }

  async sendToCaptain(captainId: string, type: string, title: string, body: string, data?: any): Promise<Notification> {
    const notification = this.notificationRepository.create({
      userId: captainId,
      userType: 'captain',
      type: type as any,
      title,
      body,
      data,
    })

    const saved = await this.notificationRepository.save(notification)

    const captain = await this.captainRepository.findOne({ where: { id: captainId } })
    if (captain?.notificationToken) {
      await this.sendFcmNotification(captain.notificationToken, title, body, data)
    }

    return saved
  }

  async sendToAdmins(type: string, title: string, body: string, data?: any): Promise<void> {
    const admins = await this.userRepository.find({ where: { role: 'administrator' as any } })
    for (const admin of admins) {
      await this.sendToUser(admin.id, type, title, body, data)
    }
  }

  async getUserNotifications(userId: string, page = 1, limit = 20): Promise<any> {
    const [notifications, total] = await this.notificationRepository.findAndCount({
      where: { userId },
      skip: (page - 1) * limit,
      take: limit,
      order: { createdAt: 'DESC' },
    })

    return {
      data: notifications,
      meta: {
        total, page, limit,
        totalPages: Math.ceil(total / limit),
      },
    }
  }

  async markAsRead(notificationId: string): Promise<void> {
    await this.notificationRepository.update(notificationId, {
      isRead: true,
      readAt: new Date(),
    })
  }

  async markAllAsRead(userId: string): Promise<void> {
    await this.notificationRepository.update(
      { userId, isRead: false },
      { isRead: true, readAt: new Date() },
    )
  }

  async getUnreadCount(userId: string): Promise<number> {
    return this.notificationRepository.count({ where: { userId, isRead: false } })
  }

  private async sendFcmNotification(token: string, title: string, body: string, data?: any): Promise<void> {
    try {
      if (process.env.FIREBASE_PROJECT_ID && process.env.FIREBASE_PRIVATE_KEY) {
        const admin = require('firebase-admin')
        if (!admin.apps.length) {
          admin.initializeApp({
            credential: admin.credential.cert({
              projectId: process.env.FIREBASE_PROJECT_ID,
              clientEmail: process.env.FIREBASE_CLIENT_EMAIL,
              privateKey: process.env.FIREBASE_PRIVATE_KEY?.replace(/\\n/g, '\n'),
            }),
          })
        }

        await admin.messaging().send({
          notification: { title, body },
          data: data ? Object.fromEntries(Object.entries(data).map(([k, v]) => [k, String(v)])) : undefined,
          token,
        })
      } else {
        this.logger.warn('Firebase not configured. Skipping FCM notification.')
      }
    } catch (error) {
      this.logger.error('Failed to send FCM notification', error)
    }
  }
}
