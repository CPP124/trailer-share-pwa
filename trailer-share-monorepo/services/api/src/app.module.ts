import { Module } from '@nestjs/common';
import { AuthModule } from './modules/auth/auth.module';
import { UsersModule } from './modules/users/users.module';
import { TrailersModule } from './modules/trailers/trailers.module';
import { BookingsModule } from './modules/bookings/bookings.module';
import { InspectionsModule } from './modules/inspections/inspections.module';
import { PaymentsModule } from './modules/payments/payments.module';
import { DocumentsModule } from './modules/documents/documents.module';

@Module({
  imports: [
    AuthModule, UsersModule, TrailersModule, BookingsModule, InspectionsModule, PaymentsModule, DocumentsModule
  ],
})
export class AppModule {}
