using System.Data;
using Dapper;
using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.Entity;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;

namespace EduApp.DAL.Implementations;

public class ModuloNavDA : IModuloNavDA
{
    private readonly string _connectionString;

    public ModuloNavDA(IConfiguration config)
    {
        _connectionString = config.GetConnectionString(Constantes.ConnectionStringKey)!;
    }

    public async Task<List<ModuloNavDTO>> ObtenerPorRolAsync(int rolId)
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<ModuloNavDTO>(
            "sp_ObtenerModulosNavPorRol",
            new { RolId = rolId },
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }

    public async Task<List<ModuloNavBE>> ListarTodosAsync()
    {
        using var conn = new SqlConnection(_connectionString);
        var result = await conn.QueryAsync<ModuloNavBE>(
            "sp_ListarModulosNav",
            commandType: CommandType.StoredProcedure
        );
        return result.ToList();
    }

    public async Task<int> AgregarAsync(ModuloNavCrearDTO dto)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QuerySingleAsync<int>(
            "sp_AgregarModuloNav",
            new { dto.Nombre, dto.Componente, dto.Icono, dto.Ruta, dto.Orden, dto.PadreId },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task ModificarAsync(int id, ModuloNavModificarDTO dto)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_ModificarModuloNav",
            new { Id = id, dto.Nombre, dto.Componente, dto.Icono, dto.Ruta, dto.Orden, dto.PadreId, dto.Activo },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task EliminarAsync(int id)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_EliminarModuloNav",
            new { Id = id },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task AsignarRolAsync(int rolId, int moduloNavId)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_AsignarModuloNavRol",
            new { RolId = rolId, ModuloNavId = moduloNavId },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task QuitarRolAsync(int rolId, int moduloNavId)
    {
        using var conn = new SqlConnection(_connectionString);
        await conn.ExecuteAsync(
            "sp_QuitarModuloNavRol",
            new { RolId = rolId, ModuloNavId = moduloNavId },
            commandType: CommandType.StoredProcedure
        );
    }
}
