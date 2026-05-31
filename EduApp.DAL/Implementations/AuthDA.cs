using System.Data;
using Dapper;
using EduApp.Common;
using EduApp.DAL.Interfaces;
using EduApp.Entity;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;

namespace EduApp.DAL.Implementations;

public class AuthDA : IAuthDA
{
    private readonly string _connectionString;

    public AuthDA(IConfiguration config)
    {
        _connectionString = config.GetConnectionString(Constantes.ConnectionStringKey)!;
    }

    public async Task<UsuarioLoginBE?> ObtenerUsuarioLoginAsync(string correo)
    {
        using var conn = new SqlConnection(_connectionString);
        return await conn.QueryFirstOrDefaultAsync<UsuarioLoginBE>(
            "sp_ObtenerUsuarioLogin",
            new { Correo = correo },
            commandType: CommandType.StoredProcedure
        );
    }
}
