import {
  Component,
  OnInit
} from '@angular/core';

import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-sidebar',
  standalone: true,
  imports: [
    CommonModule,
    RouterLink
  ],
  templateUrl: './sidebar.html',
  styleUrl: './sidebar.scss'
})
export class SidebarComponent implements OnInit {

  modulos: any[] = [];

  ngOnInit(): void {

    const data =
      localStorage.getItem('modulos');

    if (data) {
      this.modulos = JSON.parse(data);
    }

  }

}