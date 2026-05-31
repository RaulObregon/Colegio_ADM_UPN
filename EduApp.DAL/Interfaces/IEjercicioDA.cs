using EduApp.DTO;
using EduApp.Entity;

namespace EduApp.DAL.Interfaces;

public interface IEjercicioDA
{
    Task<List<EjercicioDTO>> ObtenerEjerciciosAsync(int moduloId, int grado, int? nivel, int cantidad);
    Task<EjercicioBE?> ObtenerPorIdAsync(int id, int moduloId, int grado);
    Task RegistrarPuntajeAsync(int usuarioId, int moduloId, int puntos);
    Task<List<PuntajeDTO>> ObtenerPuntajesAsync(int usuarioId, int moduloId);
    Task<int> ObtenerPuntajeTotalAsync(int usuarioId, int moduloId);
}
