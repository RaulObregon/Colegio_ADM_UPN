using System.Data;
using Dapper;
using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;

namespace EduApp.DAL.Implementations;

public class ModuloDA : IModuloDA
{
    private readonly string _connectionString;

    public ModuloDA(IConfiguration config)
    {
        _connectionString = config.GetConnectionString(Constantes.ConnectionStringKey)!;
    }

    public async Task<List<ModuloDTO>> ObtenerModulosPorGradoAsync(int grado)
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<ModuloDTO>(
            "sp_ObtenerModulosPorGrado",
            new { Grado = grado },
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }
}
