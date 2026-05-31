using System.Security.Claims;
using EduApp.Common;
using Microsoft.AspNetCore.Mvc;

namespace EduApp.API.Controllers;

public abstract class BaseController : ControllerBase
{
    protected int ObtenerUsuarioId()
    {
        var claim = User.FindFirstValue(ClaimTypes.NameIdentifier);
        return int.TryParse(claim, out var id) ? id : 0;
    }

    protected List<int> ObtenerModulos()
    {
        return User.FindAll(JwtHelper.ClaimModulo)
                   .Select(c => int.TryParse(c.Value, out var id) ? id : 0)
                   .Where(id => id > 0)
                   .ToList();
    }

    protected int? ObtenerGrado()
    {
        var claim = User.FindFirstValue("grado");
        return int.TryParse(claim, out var grado) ? grado : null;
    }

    protected bool TieneAccesoModulo(int moduloId)
    {
        return ObtenerModulos().Contains(moduloId);
    }
}
