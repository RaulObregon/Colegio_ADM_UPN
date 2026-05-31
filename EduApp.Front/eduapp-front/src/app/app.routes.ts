import { Routes } from '@angular/router';
import { authGuard } from './core/guards/auth-guard';
import { LoginComponent } from './pages/login/login';
import { UsuariosComponent } from './pages/admin/usuarios/usuarios';
import { MainLayoutComponent } from './layout/main-layout/main-layout';
import { DashboardComponent } from './pages/dashboard/dashboard';


export const routes: Routes = [

  // LOGIN
  {
    path: 'login',
    component: LoginComponent
  },

  // APP PRINCIPAL
  {
    path: '',
    component: MainLayoutComponent,
    canActivate: [authGuard],
    children: [
      {
        path: 'dashboard',
        component: DashboardComponent
      },
      {
        path: 'admin/usuarios',
        component: UsuariosComponent
      }
    ]
  },

  // REDIRECCIÓN POR DEFECTO
  {
    path: '',
    redirectTo: 'login',
    pathMatch: 'full'
  }
];