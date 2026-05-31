namespace EduApp.DTO;

// Ejercicio que se envía al frontend (sin la respuesta correcta)
public class EjercicioDTO
{
    public int Id { get; set; }
    public string Pregunta { get; set; } = string.Empty;
    public string OpcionA { get; set; } = string.Empty;
    public string OpcionB { get; set; } = string.Empty;
    public string OpcionC { get; set; } = string.Empty;
    public string OpcionD { get; set; } = string.Empty;
    public int Nivel { get; set; }
    public string? Tema { get; set; }
}
