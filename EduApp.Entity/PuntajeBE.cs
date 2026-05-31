namespace EduApp.Entity;

public class PuntajeBE
{
    public int Id { get; set; }
    public int UsuarioId { get; set; }
    public int ModuloId { get; set; }
    public int Puntaje { get; set; }
    public DateTime FechaRegistro { get; set; }
}
