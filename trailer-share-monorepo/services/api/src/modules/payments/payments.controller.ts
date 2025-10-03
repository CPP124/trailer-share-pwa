import { Controller, Get, Post, Body, Param } from '@nestjs/common';

@Controller('payments')
export class PaymentsController {
  @Get()
  getAll() { return ['payments']; }
}
