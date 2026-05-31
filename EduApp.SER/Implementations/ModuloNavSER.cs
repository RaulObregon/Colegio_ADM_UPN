using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.Entity;
using EduApp.SER.Interfaces;

namespace EduApp.SER.Implementations;

public class ModuloNavSER : IModuloNavSER
{
    private readonly IModuloNavDA _moduloNavDA;

    public ModuloNavSER(IModuloNavDA moduloNavDA)
    {
        _moduloNavDA = moduloNavDA;
    }

    public async Task<List<ModuloNavDTO>> ObtenerPorRolAsync(int rolId) =>
        await _moduloNavDA.ObtenerPorRolAsync(rolId);

    public async Task<List<ModuloNavBE>> ListarTodosAsync() =>
        await _moduloNavDA.ListarTodosAsync();

    public async Task<int> AgregarAsync(ModuloNavCrearDTO dto) =>
        await _moduloNavDA.AgregarAsync(dto);

    public async Task ModificarAsync(int id, ModuloNavModificarDTO dto) =>
        await _moduloNavDA.ModificarAsync(id, dto);

    public async Task EliminarAsync(int id) =>
        await _moduloNavDA.EliminarAsync(id);

    public async Task AsignarRolAsync(int rolId, int moduloNavId) =>
        await _moduloNavDA.AsignarRolAsync(rolId, moduloNavId);

    public async Task QuitarRolAsync(int rolId, int moduloNavId) =>
        await _moduloNavDA.QuitarRolAsync(rolId, moduloNavId);
}
