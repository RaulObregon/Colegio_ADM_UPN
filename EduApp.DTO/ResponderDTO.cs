namespace EduApp.DTO;

// Lo que envía el alumno al responder un ejercicio
public class ResponderDTO
{
    public int EjercicioId { get; set; }
    public char Respuesta { get; set; }  // 'A', 'B', 'C' o 'D'
}
