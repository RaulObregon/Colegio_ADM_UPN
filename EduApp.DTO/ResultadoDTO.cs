namespace EduApp.DTO;

// Resultado que recibe el alumno tras responder
public class ResultadoDTO
{
    public bool EsCorrecto { get; set; }
    public char RespuestaCorrecta { get; set; }
    public string Mensaje { get; set; } = string.Empty;
    public int PuntosGanados { get; set; }
}
