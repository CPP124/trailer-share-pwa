import { Controller, Get, Post, Body, Param } from '@nestjs/common';

@Controller('documents')
export class DocumentsController {
  @Get()
  getAll() { return ['documents']; }
}
