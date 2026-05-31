namespace EduApp.Entity;

public class PerfilBE
{
    public int Id { get; set; }
    public int UsuarioId { get; set; }
    public string Nombre { get; set; } = string.Empty;
    public string Apellido { get; set; } = string.Empty;
    public int? Grado { get; set; }
    public char? Seccion { get; set; }
}
