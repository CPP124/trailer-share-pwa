import { Module } from '@nestjs/common';
import { TrailersController } from './trailers.controller';

@Module({
  controllers: [TrailersController],
})
export class TrailersModule {}