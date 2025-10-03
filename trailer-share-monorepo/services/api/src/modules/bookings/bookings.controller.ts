import { Controller, Get, Post, Body, Param } from '@nestjs/common';

@Controller('bookings')
export class BookingsController {
  @Get()
  getAll() { return ['bookings']; }
}
