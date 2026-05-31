using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.SER.Interfaces;

namespace EduApp.SER.Implementations;

public class UsuarioSER : IUsuarioSER
{
    private readonly IUsuarioDA _usuarioDA;

    public UsuarioSER(IUsuarioDA usuarioDA)
    {
        _usuarioDA = usuarioDA;
    }

    public async Task<UsuarioDTO?> ObtenerPorIdAsync(int id)
    {
        var usuario = await _usuarioDA.ObtenerPorIdAsync(id);
        if (usuario is null) return null;

        return new UsuarioDTO { Id = usuario.Id, Correo = usuario.Correo };
    }

    public async Task<int?> ObtenerGradoAsync(int usuarioId) =>
        await _usuarioDA.ObtenerGradoAsync(usuarioId);

    public async Task<List<UsuarioDTO>> ListarAsync()
    {
        return await _usuarioDA.ListarAsync();
    }

    public async Task<UsuarioDTO?> ObtenerAsync(int id)
    {
        return await _usuarioDA.ObtenerAsync(id);
    }

    public async Task CrearAsync(UsuarioCrearDTO dto)
    {
        await _usuarioDA.CrearAsync(dto);
    }

    public async Task ActualizarAsync(UsuarioActualizaDTO dto)
    {
        await _usuarioDA.ActualizarAsync(dto);
    }

    public async Task EliminarAsync(int id)
    {
        await _usuarioDA.EliminarAsync(id);
    }
}
