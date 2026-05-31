using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.SER.Interfaces;
using Microsoft.Extensions.Configuration;

namespace EduApp.SER.Implementations;

public class AuthSER : IAuthSER
{
    private readonly IAuthDA        _authDA;
    private readonly IModuloDA      _moduloDA;
    private readonly IModuloNavDA   _moduloNavDA;
    private readonly IConfiguration _config;

    public AuthSER(IAuthDA authDA, IModuloDA moduloDA, IModuloNavDA moduloNavDA, IConfiguration config)
    {
        _authDA     = authDA;
        _moduloDA   = moduloDA;
        _moduloNavDA = moduloNavDA;
        _config     = config;
    }

    public async Task<(bool success, string token, string message, UsuarioDTO? data, List<ModuloNavDTO>? modulos)> LoginAsync(LoginDTO dto)
    {
        var usuario = await _authDA.ObtenerUsuarioLoginAsync(dto.Correo);

        //if (usuario is null || !Cifrado.VerificarPassword(dto.Password, usuario.PasswordHash))
        //    return (false, string.Empty, Constantes.Mensajes.CredencialesIncorrectas, null, null);

        if (usuario is null)
            return (false, string.Empty, "Usuario null", null, null);

        var valido = Cifrado.VerificarPassword(dto.Password, usuario.PasswordHash);

        Console.WriteLine($"PASSWORD: {dto.Password}");
        Console.WriteLine($"HASH: {usuario.PasswordHash}");
        Console.WriteLine($"VALIDO: {valido}");

        if (!valido)
            return (false, string.Empty, "Password incorrecto", null, null);

        var modulosAcademicos = usuario.Grado.HasValue
            ? (await _moduloDA.ObtenerModulosPorGradoAsync(usuario.Grado.Value)).Select(m => m.Id)
            : Enumerable.Empty<int>();

        var token = JwtHelper.GenerarToken(
            usuario.Id,
            usuario.Correo,
            usuario.RolNombre,
            usuario.Grado,
            modulosAcademicos,
            _config["Jwt:Key"]!,
            _config["Jwt:Issuer"]!,
            _config["Jwt:Audience"]!
        );

        var modulosNav = await _moduloNavDA.ObtenerPorRolAsync(usuario.RolId);
        var data = new UsuarioDTO
        {
            Id       = usuario.Id,
            Correo   = usuario.Correo,
            Rol      = usuario.RolNombre,
            Nombre   = usuario.PerfilNombre,
            Apellido = usuario.PerfilApellido,
            Grado    = usuario.Grado,
            Seccion  = usuario.Seccion
        };
      
        return (true, token, Constantes.Mensajes.LoginExitoso, data, modulosNav);
    }

}
