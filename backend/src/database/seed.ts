import 'reflect-metadata'
import 'dotenv/config'
import { DataSource } from 'typeorm'
import * as bcrypt from 'bcrypt'
import { v4 as uuidv4 } from 'uuid'

async function seed() {
  const dataSource = new DataSource({
    type: 'postgres',
    host: process.env.DATABASE_HOST || 'localhost',
    port: Number(process.env.DATABASE_PORT) || 5432,
    username: process.env.DATABASE_USERNAME || 'postgres',
    password: process.env.DATABASE_PASSWORD || 'postgres',
    database: process.env.DATABASE_NAME || 'delv_platform_db',
    ssl:
      process.env.DATABASE_SSL === 'true' ||
      (process.env.DATABASE_HOST || '').includes('supabase')
        ? { rejectUnauthorized: false }
        : false,
    entities: [],
    synchronize: false,
  })

  await dataSource.initialize()

  const phone = '0597915437'
  const password = 'aa123456789'
  const hashedPassword = await bcrypt.hash(password, 10)

  const result = await dataSource.query(
    'SELECT id, role FROM users WHERE phone = $1',
    [phone],
  )

  if (result.length > 0) {
    const existing = result[0]
    await dataSource.query(
      `UPDATE users SET password = $1, role = $2, status = $3 WHERE phone = $4`,
      [hashedPassword, 'administrator', 'active', phone],
    )
    console.log(`Existing user with phone ${phone} updated to super admin.`)
    await dataSource.destroy()
    return
  }

  const id = uuidv4()
  await dataSource.query(
    `INSERT INTO users
      (id, full_name, national_id, phone, password, role, status, rating, total_orders, average_rating, is_subscribed, has_appealed, created_at, updated_at)
    VALUES
      ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, now(), now())`,
    [
      id,
      'Super Admin',
      'ADMIN-SUPER-001',
      phone,
      hashedPassword,
      'administrator',
      'active',
      5.0,
      0,
      5.0,
      false,
      false,
    ],
  )

  console.log(`Super admin created successfully with phone: ${phone}`)
  await dataSource.destroy()
}

seed().catch((error) => {
  console.error('Seed failed:', error)
  process.exit(1)
})
