import { HttpException, HttpStatus } from '@nestjs/common'

export class CustomException extends HttpException {
  constructor(
    status: HttpStatus,
    message: string,
    public errors?: any,
  ) {
    super({ status, message, errors }, status)
  }
}

export class PaymentException extends CustomException {
  constructor(message: string, errors?: any) {
    super(HttpStatus.PAYMENT_REQUIRED, message, errors)
  }
}

export class FreezeException extends CustomException {
  constructor(message: string, errors?: any) {
    super(HttpStatus.LOCKED, message, errors)
  }
}
