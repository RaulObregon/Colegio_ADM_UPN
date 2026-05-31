using EduApp.SER.Interfaces;
using EduApp.DTO;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

[ApiController]
[Route("api/auth")]
public class AuthController : ControllerBase
{
    private readonly IAuthSER _authSER;

    public AuthController(IAuthSER authSER)
    {
        _authSER = authSER;
    }
    [HttpGet("hash")]
    public IActionResult Hash()
    {
        var hash = BCrypt.Net.BCrypt.HashPassword("Admin123!");
        return Ok(hash);
    }
    // POST api/auth/login
    [HttpPost("login")]
    public async Task<IActionResult> Login([FromBody] LoginDTO dto)
    {
        var (success, token, message, data, modulos) = await _authSER.LoginAsync(dto);

        if (!success)
            return Unauthorized(RespuestaDTO<object>.Error(message));

        return Ok(RespuestaDTO<object>.Ok(new { token, usuario = data, modulos }, message));
    }
}
