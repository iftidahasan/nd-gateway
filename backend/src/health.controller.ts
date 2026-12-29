import { Controller, Get } from '@nestjs/common';

@Controller('health')
export class HealthController {
  @Get()
  health() {
    return {
      status: 'ok',
      service: 'erp-android-gateway',
      note: 'Scaffold only; production readiness checks are not implemented.'
    };
  }
}
