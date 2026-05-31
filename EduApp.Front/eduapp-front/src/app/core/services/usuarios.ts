import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';

@Injectable({
  providedIn: 'root'
})
export class UsuariosService {

  private api =
    'https://localhost:7119/api/usuarios';

  constructor(
    private http: HttpClient
  ) {}

  listar() {
    return this.http.get(this.api);
  }

}