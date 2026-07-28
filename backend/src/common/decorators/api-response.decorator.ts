export class ApiResponseDto<T = any> {
  success: boolean
  message?: string
  data?: T
  errors?: any
  meta?: any

  constructor(partial: Partial<ApiResponseDto<T>>) {
    Object.assign(this, partial)
  }
}
