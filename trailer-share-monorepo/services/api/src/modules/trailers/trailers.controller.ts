import { Controller, Get, Post, Body, Param } from '@nestjs/common';

@Controller('trailers')
export class TrailersController {
  @Get()
  getAll() { return ['trailers']; }
}
