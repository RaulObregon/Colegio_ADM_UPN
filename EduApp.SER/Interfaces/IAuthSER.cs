using EduApp.DTO;

namespace EduApp.SER.Interfaces;

public interface IAuthSER
{
    Task<(bool success, string token, string message, UsuarioDTO? data, List<ModuloNavDTO>? modulos)> LoginAsync(LoginDTO dto);
}
