using EduApp.DTO;
using EduApp.Entity;

namespace EduApp.SER.Interfaces;

public interface IParametroSER
{
    Task<List<ParametroBE>> ListarTodosAsync();
    Task<string?> ObtenerValorAsync(string clave);
    Task<int> ObtenerValorIntAsync(string clave, int valorPorDefecto);
    Task<List<ParametroBE>> ObtenerPorGrupoAsync(string grupo);
    Task<int> AgregarAsync(ParametroCrearDTO dto);
    Task ModificarAsync(int id, ParametroModificarDTO dto);
    Task EliminarAsync(int id);
}
