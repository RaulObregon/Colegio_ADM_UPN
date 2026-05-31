using EduApp.Common;
using EduApp.SER.Interfaces;
using EduApp.DTO;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

[ApiController]
[Route("api/parametros")]
[Authorize(Roles = Constantes.Roles.Admin)]
public class ParametroController : BaseController
{
    private readonly IParametroSER _parametroSER;

    public ParametroController(IParametroSER parametroSER)
    {
        _parametroSER = parametroSER;
    }

    [HttpGet]
    public async Task<IActionResult> Listar()
    {
        var parametros = await _parametroSER.ListarTodosAsync();
        return Ok(RespuestaDTO<object>.Ok(parametros));
    }

    [HttpGet("grupo/{grupo}")]
    public async Task<IActionResult> ListarPorGrupo(string grupo)
    {
        var parametros = await _parametroSER.ObtenerPorGrupoAsync(grupo);
        return Ok(RespuestaDTO<object>.Ok(parametros));
    }

    [HttpPost]
    public async Task<IActionResult> Agregar([FromBody] ParametroCrearDTO dto)
    {
        var id = await _parametroSER.AgregarAsync(dto);
        return Ok(RespuestaDTO<object>.Ok(new { id }, Constantes.Mensajes.OperacionExitosa));
    }

    [HttpPut("{id}")]
    public async Task<IActionResult> Modificar(int id, [FromBody] ParametroModificarDTO dto)
    {
        await _parametroSER.ModificarAsync(id, dto);
        return Ok(RespuestaDTO<object>.Ok(null!, Constantes.Mensajes.OperacionExitosa));
    }

    [HttpDelete("{id}")]
    public async Task<IActionResult> Eliminar(int id)
    {
        await _parametroSER.EliminarAsync(id);
        return Ok(RespuestaDTO<object>.Ok(null!, Constantes.Mensajes.OperacionExitosa));
    }
}
