namespace EduApp.Entity;

// Resultado plano del SP sp_ObtenerUsuarioLogin — usado por AuthDA
public class UsuarioLoginBE
{
    public int Id { get; set; }
    public string Correo { get; set; } = string.Empty;
    public string PasswordHash { get; set; } = string.Empty;
    public int RolId { get; set; }
    public string RolNombre { get; set; } = string.Empty;
    public string PerfilNombre { get; set; } = string.Empty;
    public string PerfilApellido { get; set; } = string.Empty;
    public int? Grado { get; set; }
    public char? Seccion { get; set; }
}
