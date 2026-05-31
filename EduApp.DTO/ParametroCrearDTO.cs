namespace EduApp.DTO;

public class ParametroCrearDTO
{
    public string Clave { get; set; } = string.Empty;
    public string Valor { get; set; } = string.Empty;
    public string? Descripcion { get; set; }
    public string Grupo { get; set; } = "general";
}
