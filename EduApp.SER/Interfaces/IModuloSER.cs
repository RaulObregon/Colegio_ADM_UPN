using EduApp.DTO;

namespace EduApp.SER.Interfaces;

public interface IModuloSER
{
    Task<List<ModuloDTO>> ObtenerModulosPorGradoAsync(int grado);
}
