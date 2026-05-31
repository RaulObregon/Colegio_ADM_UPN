using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.SER.Interfaces;

namespace EduApp.SER.Implementations;

public class EjercicioSER : IEjercicioSER
{
    private readonly IEjercicioDA  _ejercicioDA;
    private readonly IParametroDA  _parametroDA;

    public EjercicioSER(IEjercicioDA ejercicioDA, IParametroDA parametroDA)
    {
        _ejercicioDA  = ejercicioDA;
        _parametroDA  = parametroDA;
    }

    public async Task<List<EjercicioDTO>> ObtenerEjerciciosAsync(
        int moduloId, int grado, int? nivel, int? cantidad)
    {
        var cantidadDefault = await ObtenerValorIntAsync("ejercicios_por_sesion", 10);
        return await _ejercicioDA.ObtenerEjerciciosAsync(moduloId, grado, nivel, cantidad ?? cantidadDefault);
    }

    public async Task<(bool ok, string error, ResultadoDTO? resultado)> ResponderAsync(
        int usuarioId, int moduloId, int grado, ResponderDTO dto)
    {
        var ejercicio = await _ejercicioDA.ObtenerPorIdAsync(dto.EjercicioId, moduloId, grado);

        if (ejercicio is null)
            return (false, Constantes.Mensajes.EjercicioNoEncontrado, null);

        var esCorrecto = char.ToUpper(dto.Respuesta) == ejercicio.RespuestaCorrecta;
        var puntos     = esCorrecto
            ? await ObtenerValorIntAsync($"puntos_nivel_{ejercicio.Nivel}", 10)
            : 0;

        if (esCorrecto)
            await _ejercicioDA.RegistrarPuntajeAsync(usuarioId, moduloId, puntos);

        var mensajes = await _parametroDA.ObtenerPorGrupoAsync(
            esCorrecto ? "mensajes_correctos" : "mensajes_incorrectos"
        );

        var rng     = new Random();
        var mensaje = mensajes.Count > 0
            ? mensajes[rng.Next(mensajes.Count)].Valor
            : esCorrecto ? "¡Correcto!" : "Inténtalo de nuevo.";

        return (true, string.Empty, new ResultadoDTO
        {
            EsCorrecto        = esCorrecto,
            RespuestaCorrecta = ejercicio.RespuestaCorrecta,
            Mensaje           = mensaje,
            PuntosGanados     = puntos
        });
    }

    public async Task<List<PuntajeDTO>> ObtenerPuntajesAsync(int usuarioId, int moduloId) =>
        await _ejercicioDA.ObtenerPuntajesAsync(usuarioId, moduloId);

    public async Task<int> ObtenerPuntajeTotalAsync(int usuarioId, int moduloId) =>
        await _ejercicioDA.ObtenerPuntajeTotalAsync(usuarioId, moduloId);

    private async Task<int> ObtenerValorIntAsync(string clave, int valorPorDefecto)
    {
        var param = await _parametroDA.ObtenerPorClaveAsync(clave);
        return param is not null && int.TryParse(param.Valor, out var val) ? val : valorPorDefecto;
    }
}
