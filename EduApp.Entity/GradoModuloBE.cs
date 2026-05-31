namespace EduApp.Entity;

public class GradoModuloBE
{
    public int Id { get; set; }
    public int Grado { get; set; }
    public int ModuloId { get; set; }
    public bool Activo { get; set; } = true;
}
