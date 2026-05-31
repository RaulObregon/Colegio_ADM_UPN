using System.Data;
using Dapper;
using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.Entity;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;

namespace EduApp.DAL.Implementations;

public class ParametroDA : IParametroDA
{
    private readonly string _connectionString;

    public ParametroDA(IConfiguration config)
    {
        _connectionString = config.GetConnectionString(Constantes.ConnectionStringKey)!;
    }

    public async Task<List<ParametroBE>> ListarTodosAsync()
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<ParametroBE>(
            "sp_ListarParametros",
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }

    public async Task<ParametroBE?> ObtenerPorClaveAsync(string clave)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QueryFirstOrDefaultAsync<ParametroBE>(
            "sp_ObtenerParametro",
            new { Clave = clave },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task<List<ParametroBE>> ObtenerPorGrupoAsync(string grupo)
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<ParametroBE>(
            "sp_ObtenerParametrosPorGrupo",
            new { Grupo = grupo },
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }

    public async Task<int> AgregarAsync(ParametroCrearDTO dto)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QuerySingleAsync<int>(
            "sp_AgregarParametro",
            new { dto.Clave, dto.Valor, dto.Descripcion, dto.Grupo },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task ModificarAsync(int id, ParametroModificarDTO dto)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_ModificarParametro",
            new { Id = id, dto.Valor, dto.Descripcion },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task EliminarAsync(int id)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_EliminarParametro",
            new { Id = id },
            commandType: CommandType.StoredProcedure
        );
    }
}
