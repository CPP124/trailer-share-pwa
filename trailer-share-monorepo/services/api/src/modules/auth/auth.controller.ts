import { Controller, Get, Post, Body, Param } from '@nestjs/common';

@Controller('auth')
export class AuthController {
  @Get()
  getAll() { return ['auth']; }
}
