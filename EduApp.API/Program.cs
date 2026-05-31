using System.Text;
using EduApp.DAL.Implementations;
using EduApp.DAL.Interfaces;
using EduApp.SER.Implementations;
using EduApp.SER.Interfaces;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi.Models;

var builder = WebApplication.CreateBuilder(args);

// --- Inyección de dependencias por capas ---

// DAL
builder.Services.AddScoped<IAuthDA,       AuthDA>();
builder.Services.AddScoped<IUsuarioDA,    UsuarioDA>();
builder.Services.AddScoped<IEjercicioDA,  EjercicioDA>();
builder.Services.AddScoped<IModuloDA,     ModuloDA>();
builder.Services.AddScoped<IModuloNavDA,  ModuloNavDA>();
builder.Services.AddScoped<IParametroDA,  ParametroDA>();

// SER
builder.Services.AddScoped<IAuthSER,       AuthSER>();
builder.Services.AddScoped<IUsuarioSER,    UsuarioSER>();
builder.Services.AddScoped<IEjercicioSER,  EjercicioSER>();
builder.Services.AddScoped<IModuloSER,     ModuloSER>();
builder.Services.AddScoped<IModuloNavSER,  ModuloNavSER>();
builder.Services.AddScoped<IParametroSER,  ParametroSER>();

// --- Autenticación JWT ---
var jwtKey = builder.Configuration["Jwt:Key"]!;
builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer           = true,
            ValidateAudience         = true,
            ValidateLifetime         = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer              = builder.Configuration["Jwt:Issuer"],
            ValidAudience            = builder.Configuration["Jwt:Audience"],
            IssuerSigningKey         = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey))
        };
    });

// --- CORS para el frontend Angular ---
builder.Services.AddCors(options =>
{
    options.AddPolicy("FrontendPolicy", policy =>
        policy.WithOrigins("http://localhost:4200")
              .AllowAnyHeader()
              .AllowAnyMethod());
});

builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();

// --- Swagger con soporte JWT Bearer ---
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new OpenApiInfo { Title = "EduApp API", Version = "v1" });
    c.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Description = "JWT. Ejemplo: Bearer {token}",
        Name        = "Authorization",
        In          = ParameterLocation.Header,
        Type        = SecuritySchemeType.ApiKey,
        Scheme      = "Bearer"
    });
    c.AddSecurityRequirement(new OpenApiSecurityRequirement
    {
        {
            new OpenApiSecurityScheme
            {
                Reference = new OpenApiReference { Type = ReferenceType.SecurityScheme, Id = "Bearer" }
            },
            Array.Empty<string>()
        }
    });
});

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();
app.UseCors("FrontendPolicy");
app.UseAuthentication();
app.UseAuthorization();
app.MapControllers();

app.Run();
