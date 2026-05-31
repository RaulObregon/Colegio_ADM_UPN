using EduApp.DTO;
using EduApp.Entity;

namespace EduApp.DAL.Interfaces;

public interface IUsuarioDA
{
    Task<List<UsuarioDTO>> ListarAsync();


    Task<UsuarioDTO?> ObtenerAsync(int id);
    Task<UsuarioBE?> ObtenerPorIdAsync(int id);
    Task<int?> ObtenerGradoAsync(int usuarioId);
    Task CrearAsync(UsuarioCrearDTO dto);
    Task ActualizarAsync(UsuarioActualizaDTO dto);

    Task EliminarAsync(int id);
}
