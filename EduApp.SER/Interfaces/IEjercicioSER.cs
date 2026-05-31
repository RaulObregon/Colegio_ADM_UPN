using EduApp.DTO;

namespace EduApp.SER.Interfaces;

public interface IEjercicioSER
{
    Task<List<EjercicioDTO>> ObtenerEjerciciosAsync(int moduloId, int grado, int? nivel, int? cantidad);
    Task<(bool ok, string error, ResultadoDTO? resultado)> ResponderAsync(
        int usuarioId, int moduloId, int grado, ResponderDTO dto);
    Task<List<PuntajeDTO>> ObtenerPuntajesAsync(int usuarioId, int moduloId);
    Task<int> ObtenerPuntajeTotalAsync(int usuarioId, int moduloId);
}
