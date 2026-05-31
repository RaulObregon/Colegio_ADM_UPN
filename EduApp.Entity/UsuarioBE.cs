namespace EduApp.Entity;

public class UsuarioBE
{
    public int Id { get; set; }

    public string Nombre { get; set; } = string.Empty;

    public string Apellido { get; set; } = string.Empty;

    public string Correo { get; set; } = string.Empty;

    public string Rol { get; set; } = string.Empty;

    public int RolId { get; set; }

    public bool Activo { get; set; }
}
