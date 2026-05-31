using EduApp.Common;
using EduApp.SER.Interfaces;
using EduApp.DTO;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

[ApiController]
[Route("api/modulos")]
[Authorize]
public class ModuloController : BaseController
{
    private readonly IModuloSER _moduloSER;

    public ModuloController(IModuloSER moduloSER)
    {
        _moduloSER = moduloSER;
    }

    // GET api/modulos — devuelve los módulos que el token autoriza
    [HttpGet]
    public async Task<IActionResult> GetModulos()
    {
        var grado = ObtenerGrado();
        if (grado is null)
            return BadRequest(RespuestaDTO<object>.Error(Constantes.Mensajes.GradoNoAsignado));

        var modulosPermitidos = ObtenerModulos();
        var todosModulos = await _moduloSER.ObtenerModulosPorGradoAsync(grado.Value);
        var modulos = todosModulos.Where(m => modulosPermitidos.Contains(m.Id)).ToList();

        return Ok(RespuestaDTO<object>.Ok(new { grado, modulos }));
    }
}
