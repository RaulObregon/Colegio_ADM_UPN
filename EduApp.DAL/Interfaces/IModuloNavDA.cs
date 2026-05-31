using EduApp.DTO;
using EduApp.Entity;

namespace EduApp.DAL.Interfaces;

public interface IModuloNavDA
{
    Task<List<ModuloNavDTO>> ObtenerPorRolAsync(int rolId);
    Task<List<ModuloNavBE>> ListarTodosAsync();
    Task<int> AgregarAsync(ModuloNavCrearDTO dto);
    Task ModificarAsync(int id, ModuloNavModificarDTO dto);
    Task EliminarAsync(int id);
    Task AsignarRolAsync(int rolId, int moduloNavId);
    Task QuitarRolAsync(int rolId, int moduloNavId);
}
