namespace EduApp.API.Middleware;

// Middleware de extensión para futuras validaciones JWT personalizadas.
// La validación estándar la maneja AddAuthentication + JwtBearer en Program.cs.
public class JwtMiddleware
{
    private readonly RequestDelegate _next;

    public JwtMiddleware(RequestDelegate next)
    {
        _next = next;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        await _next(context);
    }
}
