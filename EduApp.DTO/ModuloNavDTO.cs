namespace EduApp.DTO;

public class ModuloNavDTO
{
    public int Id { get; set; }
    public string Nombre { get; set; } = string.Empty;
    public string? Componente { get; set; }
    public string? Icono { get; set; }
    public string? Ruta { get; set; }
    public int Orden { get; set; }
    public int? PadreId { get; set; }
}
