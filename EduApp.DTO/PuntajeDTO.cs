namespace EduApp.DTO;

public class PuntajeDTO
{
    public int Id { get; set; }
    public string Modulo { get; set; } = string.Empty;
    public int Puntaje { get; set; }
    public DateTime FechaRegistro { get; set; }
}
