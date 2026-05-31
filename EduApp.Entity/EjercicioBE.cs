namespace EduApp.Entity;

public class EjercicioBE
{
    public int Id { get; set; }
    public int ModuloId { get; set; }
    public string Pregunta { get; set; } = string.Empty;
    public string OpcionA { get; set; } = string.Empty;
    public string OpcionB { get; set; } = string.Empty;
    public string OpcionC { get; set; } = string.Empty;
    public string OpcionD { get; set; } = string.Empty;
    public char RespuestaCorrecta { get; set; }
    public int Nivel { get; set; } = 1;
    public string? Tema { get; set; }
    public int Grado { get; set; } = 1;
}
