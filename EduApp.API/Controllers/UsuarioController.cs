using EduApp.Common;
using EduApp.SER.Interfaces;
using EduApp.DTO;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

[ApiController]
[Route("api/usuarios")]
[Authorize]
public class UsuarioController : BaseController
{
    private readonly IUsuarioSER _usuarioSER;

    public UsuarioController(IUsuarioSER usuarioSER)
    {
        _usuarioSER = usuarioSER;
    }

    // GET api/usuarios/me
    [HttpGet("me")]
    public async Task<IActionResult> GetPerfil()
    {
        var usuarioId = ObtenerUsuarioId();
        if (usuarioId == 0) return Unauthorized();

        var usuario = await _usuarioSER.ObtenerPorIdAsync(usuarioId);
        if (usuario is null)
            return NotFound(RespuestaDTO<object>.Error(Constantes.Mensajes.UsuarioNoEncontrado));

        return Ok(RespuestaDTO<object>.Ok(usuario));
    }
    [HttpGet]
    public async Task<IActionResult> Listar()
    {
        var usuarios = await _usuarioSER.ListarAsync();

        return Ok(
            RespuestaDTO<object>.Ok(usuarios)
        );
    }
    [HttpGet("{id}")]
    public async Task<IActionResult> Obtener(int id)
    {
        var usuario = await _usuarioSER.ObtenerPorIdAsync(id);

        if (usuario is null)
        {
            return NotFound(
                RespuestaDTO<object>.Error(
                    Constantes.Mensajes.UsuarioNoEncontrado
                )
            );
        }

        return Ok(
            RespuestaDTO<object>.Ok(usuario)
        );
    }
    [HttpPost]
    public async Task<IActionResult> Crear(
    [FromBody] UsuarioCrearDTO dto
)
    {
        await _usuarioSER.CrearAsync(dto);

        return Ok(
            RespuestaDTO<object>.Ok(
                null,
                "Usuario creado correctamente"
            )
        );
    }
    [HttpPut]
    public async Task<IActionResult> Actualizar(
    [FromBody] UsuarioActualizaDTO dto
)
    {
        await _usuarioSER.ActualizarAsync(dto);

        return Ok(
            RespuestaDTO<object>.Ok(
                null,
                "Usuario actualizado correctamente"
            )
        );
    }
    [HttpDelete("{id}")]
    public async Task<IActionResult> Eliminar(int id)
    {
        await _usuarioSER.EliminarAsync(id);

        return Ok(
            RespuestaDTO<object>.Ok(
                null,
                "Usuario eliminado correctamente"
            )
        );
    }
}
