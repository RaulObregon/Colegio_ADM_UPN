using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.SER.Interfaces;

namespace EduApp.SER.Implementations;

public class ModuloSER : IModuloSER
{
    private readonly IModuloDA _moduloDA;

    public ModuloSER(IModuloDA moduloDA)
    {
        _moduloDA = moduloDA;
    }

    public async Task<List<ModuloDTO>> ObtenerModulosPorGradoAsync(int grado) =>
        await _moduloDA.ObtenerModulosPorGradoAsync(grado);
}
