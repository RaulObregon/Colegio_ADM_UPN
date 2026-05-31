import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';

import { MatCardModule } from '@angular/material/card';
import { MatFormFieldModule } from '@angular/material/form-field';
import { MatInputModule } from '@angular/material/input';
import { MatButtonModule } from '@angular/material/button';

import { AuthService } from '../../core/services/auth';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [
    CommonModule,
    FormsModule,
    MatCardModule,
    MatFormFieldModule,
    MatInputModule,
    MatButtonModule
  ],
  templateUrl: './login.html',
  styleUrl: './login.scss'
})
export class LoginComponent {

  username = '';
  password = '';

  constructor(
    private authService: AuthService,
    private router: Router
  ) {}

  login() {

    const data = {
      correo: this.username,
      password: this.password
    };

    this.authService.login(data).subscribe({

      next: (resp: any) => {

        console.log('LOGIN OK', resp);

        // Guardar token
        sessionStorage.setItem('token', resp.data.token);

        // Guardar usuario
        localStorage.setItem(
          'usuario',
          JSON.stringify(resp.data.usuario)
        );

        // Guardar módulos
        localStorage.setItem(
          'modulos',
          JSON.stringify(resp.data.modulos)
        );

        // Redireccionar
        this.router.navigate(['/dashboard']);
      },

      error: (err) => {
        console.error('ERROR LOGIN', err);
      }
    });
  }
}