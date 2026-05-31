using EduApp.Common;
using EduApp.SER.Interfaces;
using EduApp.DTO;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

[ApiController]
[Route("api/{modulo}")]   // modulo = "matematica" | "comunicacion"
[Authorize]
public class EjercicioController : BaseController
{
    private readonly IEjercicioSER _ejercicioSER;

    private static readonly Dictionary<string, int> ModuloIds = new(StringComparer.OrdinalIgnoreCase)
    {
        { "matematica",   Constantes.Modulos.Matematica },
        { "comunicacion", Constantes.Modulos.Comunicacion }
    };

    public EjercicioController(IEjercicioSER ejercicioSER)
    {
        _ejercicioSER = ejercicioSER;
    }

    // GET api/matematica/ejercicios?nivel=1&cantidad=10
    [HttpGet("ejercicios")]
    public async Task<IActionResult> GetEjercicios(
        string modulo,
        [FromQuery] int? nivel,
        [FromQuery] int? cantidad)
    {
        if (!ModuloIds.TryGetValue(modulo, out var moduloId))
            return NotFound(RespuestaDTO<object>.Error(Constantes.Mensajes.ModuloNoEncontrado));

        if (!TieneAccesoModulo(moduloId))
            return Forbid();

        var usuarioId = ObtenerUsuarioId();
        var grado     = ObtenerGrado();
        if (grado is null)
            return BadRequest(RespuestaDTO<object>.Error(Constantes.Mensajes.GradoNoAsignado));

        var ejercicios = await _ejercicioSER.ObtenerEjerciciosAsync(moduloId, grado.Value, nivel, cantidad);
        return Ok(RespuestaDTO<object>.Ok(new { grado, ejercicios }));
    }

    // POST api/matematica/responder
    [HttpPost("responder")]
    public async Task<IActionResult> Responder(string modulo, [FromBody] ResponderDTO dto)
    {
        if (!ModuloIds.TryGetValue(modulo, out var moduloId))
            return NotFound(RespuestaDTO<object>.Error(Constantes.Mensajes.ModuloNoEncontrado));

        if (!TieneAccesoModulo(moduloId))
            return Forbid();

        var usuarioId = ObtenerUsuarioId();
        var grado     = ObtenerGrado();
        if (grado is null)
            return BadRequest(RespuestaDTO<object>.Error(Constantes.Mensajes.GradoNoAsignado));

        var (ok, error, resultado) = await _ejercicioSER.ResponderAsync(usuarioId, moduloId, grado.Value, dto);
        if (!ok) return BadRequest(RespuestaDTO<object>.Error(error));

        return Ok(RespuestaDTO<object>.Ok(resultado!));
    }

    // GET api/matematica/puntajes
    [HttpGet("puntajes")]
    public async Task<IActionResult> GetPuntajes(string modulo)
    {
        if (!ModuloIds.TryGetValue(modulo, out var moduloId))
            return NotFound(RespuestaDTO<object>.Error(Constantes.Mensajes.ModuloNoEncontrado));

        if (!TieneAccesoModulo(moduloId))
            return Forbid();

        var usuarioId = ObtenerUsuarioId();

        var puntajes = await _ejercicioSER.ObtenerPuntajesAsync(usuarioId, moduloId);
        var total    = await _ejercicioSER.ObtenerPuntajeTotalAsync(usuarioId, moduloId);

        return Ok(RespuestaDTO<object>.Ok(new { total, historial = puntajes }));
    }
}
