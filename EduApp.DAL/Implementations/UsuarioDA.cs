using Dapper;
using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.DTO;
using EduApp.Entity;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;
using System.Data;

namespace EduApp.DAL.Implementations;

public class UsuarioDA : IUsuarioDA
{
    private readonly string _connectionString;

    public UsuarioDA(IConfiguration config)
    {
        _connectionString = config.GetConnectionString(Constantes.ConnectionStringKey)!;
    }

    public async Task<List<UsuarioDTO>> ListarAsync()
    {
        using var conn = new SqlConnection(_connectionString);

        var result = await conn.QueryAsync<UsuarioDTO>(
            "sp_Usuarios_Listar",
            commandType: CommandType.StoredProcedure
        );

        return result.ToList();
    }

    public async Task<UsuarioDTO?> ObtenerAsync(int id)
    {
        using var conn = new SqlConnection(_connectionString);

        return await conn.QueryFirstOrDefaultAsync<UsuarioDTO>(
            "sp_Usuarios_Obtener",
            new { Id = id },
            commandType: CommandType.StoredProcedure
        );
    }


    public async Task<UsuarioBE?> ObtenerPorIdAsync(int id)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QueryFirstOrDefaultAsync<UsuarioBE>(
            "sp_ObtenerUsuarioPorId",
            new { Id = id },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task<int?> ObtenerGradoAsync(int usuarioId)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QueryFirstOrDefaultAsync<int?>(
            "sp_ObtenerGradoAlumno",
            new { UsuarioId = usuarioId },
            commandType: CommandType.StoredProcedure
        );
    }
    public async Task CrearAsync(UsuarioCrearDTO dto)
    {
        using var conn = new SqlConnection(_connectionString);

        await conn.ExecuteAsync(
            "sp_Usuarios_Crear",
            new
            {
                dto.Nombre,
                dto.Apellido,
                dto.Correo,
                PasswordHash = Cifrado.HashPassword(dto.Password),
                dto.RolId
            },
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task ActualizarAsync(UsuarioActualizaDTO dto)
    {
        using var conn = new SqlConnection(_connectionString);

        await conn.ExecuteAsync(
            "sp_Usuarios_Actualizar",
            dto,
            commandType: CommandType.StoredProcedure
        );
    }

    public async Task EliminarAsync(int id)
    {
        using var conn = new SqlConnection(_connectionString);

        await conn.ExecuteAsync(
            "sp_Usuarios_Eliminar",
            new { Id = id },
            commandType: CommandType.StoredProcedure
        );
    }
}
