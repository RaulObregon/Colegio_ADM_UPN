using EduApp.DTO;

namespace EduApp.SER.Interfaces;

public interface IUsuarioSER
{
    Task<List<UsuarioDTO>> ListarAsync();

    Task<UsuarioDTO?> ObtenerAsync(int id);

    Task<UsuarioDTO?> ObtenerPorIdAsync(int id);
    Task<int?> ObtenerGradoAsync(int usuarioId);

    Task CrearAsync(UsuarioCrearDTO dto);

    Task ActualizarAsync(UsuarioActualizaDTO dto);

    Task EliminarAsync(int id);
}
