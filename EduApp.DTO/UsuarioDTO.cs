namespace EduApp.DTO;

public class UsuarioDTO
{
    public int Id { get; set; }
    public string Correo { get; set; } = string.Empty;
    public string Rol { get; set; } = string.Empty;
    public string Nombre { get; set; } = string.Empty;
    public string Apellido { get; set; } = string.Empty;
    public int? Grado { get; set; }
    public char? Seccion { get; set; }
}
