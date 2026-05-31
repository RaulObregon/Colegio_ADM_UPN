using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.IdentityModel.Tokens;

namespace EduApp.Common;

public static class JwtHelper
{
    public const string ClaimModulo = "modulo";

    public static string GenerarToken(
        int id,
        string correo,
        string rol,
        int? grado,
        IEnumerable<int> modulos,
        string key,
        string issuer,
        string audience,
        int horasExpiracion = 8)
    {
        var symmetricKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(key));
        var creds        = new SigningCredentials(symmetricKey, SecurityAlgorithms.HmacSha256);

        var claims = new List<Claim>
        {
            new(ClaimTypes.NameIdentifier, id.ToString()),
            new(ClaimTypes.Email,          correo),
            new(ClaimTypes.Role,           rol)
        };

        if (grado.HasValue)
            claims.Add(new Claim("grado", grado.Value.ToString()));

        foreach (var moduloId in modulos)
            claims.Add(new Claim(ClaimModulo, moduloId.ToString()));

        var token = new JwtSecurityToken(
            issuer:             issuer,
            audience:           audience,
            claims:             claims,
            expires:            DateTime.UtcNow.AddHours(horasExpiracion),
            signingCredentials: creds
        );

        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
