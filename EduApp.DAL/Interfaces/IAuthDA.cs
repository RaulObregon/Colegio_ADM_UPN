using EduApp.Entity;

namespace EduApp.DAL.Interfaces;

public interface IAuthDA
{
    Task<UsuarioLoginBE?> ObtenerUsuarioLoginAsync(string correo);
}
