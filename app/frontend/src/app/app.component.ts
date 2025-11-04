import { Component, inject } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { NgIf } from '@angular/common';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [NgIf],
  template: `
    <div style="max-width: 560px; margin: 40px auto; font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif;">
      <h1>Hälsningsdemo</h1>
      <p>Grunden i hälsningen hämtas från backend.</p>

      <div style="margin: 16px 0;">
        <label for="name">Ditt namn:</label><br/>
        <input #nameInput id="name" type="text" placeholder="Skriv ditt namn"
               style="padding: 8px; width: 100%; max-width: 360px;"/>
      </div>

      <button (click)="sayHello(nameInput.value)" style="padding: 10px 16px; cursor: pointer;">
        Hälsa
      </button>

      <div *ngIf="message" style="margin-top: 20px; font-size: 1.2rem;">
        {{ message }}
      </div>
    </div>
  `
})
export class AppComponent {
  private http = inject(HttpClient);
  base = '';
  message = '';

  constructor() {
    this.http.get('/api/greeting-base', { responseType: 'text' }).subscribe({
      next: txt => this.base = txt,
      error: () => this.base = 'Hej'
    });
  }

  sayHello(name: string) {
    const trimmed = (name || '').trim();
    this.message = trimmed ? `${this.base} ${trimmed}!` : 'Skriv in ditt namn först.';
  }
}
