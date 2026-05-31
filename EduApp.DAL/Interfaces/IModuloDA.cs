using EduApp.DTO;

namespace EduApp.DAL.Interfaces;

public interface IModuloDA
{
    Task<List<ModuloDTO>> ObtenerModulosPorGradoAsync(int grado);
}
