using EduApp.Common;
using EduApp.SER.Interfaces;
using EduApp.DTO;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

[ApiController]
[Route("api/modulos-nav")]
[Authorize(Roles = Constantes.Roles.Admin)]
public class ModuloNavController : BaseController
{
    private readonly IModuloNavSER _moduloNavSER;

    public ModuloNavController(IModuloNavSER moduloNavSER)
    {
        _moduloNavSER = moduloNavSER;
    }

    [HttpGet]
    public async Task<IActionResult> Listar()
    {
        var modulos = await _moduloNavSER.ListarTodosAsync();
        return Ok(RespuestaDTO<object>.Ok(modulos));
    }

    [HttpPost]
    public async Task<IActionResult> Agregar([FromBody] ModuloNavCrearDTO dto)
    {
        var id = await _moduloNavSER.AgregarAsync(dto);
        return Ok(RespuestaDTO<object>.Ok(new { id }, Constantes.Mensajes.OperacionExitosa));
    }

    [HttpPut("{id}")]
    public async Task<IActionResult> Modificar(int id, [FromBody] ModuloNavModificarDTO dto)
    {
        await _moduloNavSER.ModificarAsync(id, dto);
        return Ok(RespuestaDTO<object>.Ok(null!, Constantes.Mensajes.OperacionExitosa));
    }

    [HttpDelete("{id}")]
    public async Task<IActionResult> Eliminar(int id)
    {
        await _moduloNavSER.EliminarAsync(id);
        return Ok(RespuestaDTO<object>.Ok(null!, Constantes.Mensajes.OperacionExitosa));
    }

    [HttpPost("{rolId}/asignar/{moduloNavId}")]
    public async Task<IActionResult> AsignarRol(int rolId, int moduloNavId)
    {
        await _moduloNavSER.AsignarRolAsync(rolId, moduloNavId);
        return Ok(RespuestaDTO<object>.Ok(null!, Constantes.Mensajes.OperacionExitosa));
    }

    [HttpPost("{rolId}/quitar/{moduloNavId}")]
    public async Task<IActionResult> QuitarRol(int rolId, int moduloNavId)
    {
        await _moduloNavSER.QuitarRolAsync(rolId, moduloNavId);
        return Ok(RespuestaDTO<object>.Ok(null!, Constantes.Mensajes.OperacionExitosa));
    }
}
