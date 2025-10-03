import { Controller, Get, Post, Body, Param } from '@nestjs/common';

@Controller('inspections')
export class InspectionsController {
  @Get()
  getAll() { return ['inspections']; }
}
