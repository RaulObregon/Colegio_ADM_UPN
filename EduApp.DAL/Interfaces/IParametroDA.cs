using EduApp.DTO;
using EduApp.Entity;

namespace EduApp.DAL.Interfaces;

public interface IParametroDA
{
    Task<List<ParametroBE>> ListarTodosAsync();
    Task<ParametroBE?> ObtenerPorClaveAsync(string clave);
    Task<List<ParametroBE>> ObtenerPorGrupoAsync(string grupo);
    Task<int> AgregarAsync(ParametroCrearDTO dto);
    Task ModificarAsync(int id, ParametroModificarDTO dto);
    Task EliminarAsync(int id);
}
