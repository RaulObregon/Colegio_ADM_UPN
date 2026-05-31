using System.Data;
using Dapper;
using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.Entity;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;

namespace EduApp.DAL.Implementations;

public class EjercicioDA : IEjercicioDA
{
    private readonly string _connectionString;

    public EjercicioDA(IConfiguration config)
    {
        _connectionString = config.GetConnectionString(Constantes.ConnectionStringKey)!;
    }

    public async Task<List<EjercicioDTO>> ObtenerEjerciciosAsync(int moduloId, int grado, int? nivel, int cantidad)
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<EjercicioDTO>(
            "sp_ObtenerEjercicios",
            new { ModuloId = moduloId, Grado = grado, Nivel = nivel, Cantidad = cantidad },
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }

    public async Task<EjercicioBE?> ObtenerPorIdAsync(int id, int moduloId, int grado)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QueryFirstOrDefaultAsync<EjercicioBE>(
            "sp_ObtenerEjercicioPorId",
            new { Id = id, ModuloId = moduloId, Grado = grado },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task RegistrarPuntajeAsync(int usuarioId, int moduloId, int puntos)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_RegistrarPuntaje",
            new { UsuarioId = usuarioId, ModuloId = moduloId, Puntos = puntos },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task<List<PuntajeDTO>> ObtenerPuntajesAsync(int usuarioId, int moduloId)
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<PuntajeDTO>(
            "sp_ObtenerPuntajes",
            new { UsuarioId = usuarioId, ModuloId = moduloId },
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }

    public async Task<int> ObtenerPuntajeTotalAsync(int usuarioId, int moduloId)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QueryFirstOrDefaultAsync<int>(
            "sp_ObtenerPuntajeTotal",
            new { UsuarioId = usuarioId, ModuloId = moduloId },
            commandType: CommandType.StoredProcedure
        );
    }
}
