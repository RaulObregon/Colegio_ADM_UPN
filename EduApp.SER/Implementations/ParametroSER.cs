using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.Entity;
using EduApp.SER.Interfaces;

namespace EduApp.SER.Implementations;

public class ParametroSER : IParametroSER
{
    private readonly IParametroDA _parametroDA;

    public ParametroSER(IParametroDA parametroDA)
    {
        _parametroDA = parametroDA;
    }

    public async Task<List<ParametroBE>> ListarTodosAsync() =>
        await _parametroDA.ListarTodosAsync();

    public async Task<string?> ObtenerValorAsync(string clave)
    {
        var param = await _parametroDA.ObtenerPorClaveAsync(clave);
        return param?.Valor;
    }

    public async Task<int> ObtenerValorIntAsync(string clave, int valorPorDefecto)
    {
        var valor = await ObtenerValorAsync(clave);
        return int.TryParse(valor, out var resultado) ? resultado : valorPorDefecto;
    }

    public async Task<List<ParametroBE>> ObtenerPorGrupoAsync(string grupo) =>
        await _parametroDA.ObtenerPorGrupoAsync(grupo);

    public async Task<int> AgregarAsync(ParametroCrearDTO dto) =>
        await _parametroDA.AgregarAsync(dto);

    public async Task ModificarAsync(int id, ParametroModificarDTO dto) =>
        await _parametroDA.ModificarAsync(id, dto);

    public async Task EliminarAsync(int id) =>
        await _parametroDA.EliminarAsync(id);
}
