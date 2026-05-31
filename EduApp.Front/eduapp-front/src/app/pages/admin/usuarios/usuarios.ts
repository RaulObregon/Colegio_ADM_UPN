import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { OnInit } from '@angular/core';
import { UsuariosService } from '../../../core/services/usuarios';

@Component({
  selector: 'app-usuarios',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './usuarios.html',
  styleUrl: './usuarios.scss'
})
export class UsuariosComponent implements OnInit {

  usuarios: any[] = [];

  constructor(
    private usuariosService: UsuariosService
  ) {}

  ngOnInit(): void {

    this.listar();

  }

  listar() {

    this.usuariosService.listar()
      .subscribe({
        next: (resp: any) => {

  console.log('RESPUESTA API');
  console.log(resp);

  this.usuarios = resp.data;

  console.log(this.usuarios);
},
      });

  }

}