import { ApplicationConfig, provideZoneChangeDetection } from '@angular/core';
import { provideRouter } from '@angular/router';
import { provideHttpClient } from '@angular/common/http';

export const appConfig: ApplicationConfig = {
  providers: [
    // Performance optimization for change detection
    provideZoneChangeDetection({ eventCoalescing: true }),
    
    // Routing configuration (இப்போது empty routes, தேவைப்பட்டால் dashboard சேர்க்கலாம்)
    provideRouter([
      // { path: 'dashboard', component: DashboardComponent }
    ]),
    
    // Backend API (Java Spring Boot / Node.js API) உடன் connect செய்ய
    provideHttpClient()
  ]
};
