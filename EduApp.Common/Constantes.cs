namespace EduApp.Common;

public static class Constantes
{
    public const string ConnectionStringKey = "DefaultConnection";

    public static class Roles
    {
        public const string Admin      = "admin";
        public const string Docente    = "docente";
        public const string Estudiante = "estudiante";
    }

    public static class Modulos
    {
        public const int Matematica   = 1;
        public const int Comunicacion = 2;
    }

    public static class Mensajes
    {
        public const string OperacionExitosa      = "Operación exitosa";
        public const string CredencialesIncorrectas = "Credenciales incorrectas";
        public const string LoginExitoso          = "Login exitoso";
        public const string EjercicioNoEncontrado = "Ejercicio no encontrado para tu módulo y grado";
        public const string ModuloNoEncontrado    = "Módulo no encontrado";
        public const string UsuarioNoEncontrado   = "Usuario no encontrado";
        public const string GradoNoAsignado       = "Tu perfil no tiene un grado asignado.";
        public const string AccesoDenegadoModulo  = "No tienes acceso a este módulo";
    }

    public static readonly Dictionary<int, int> PuntosPorNivel = new()
    {
        { 1, 10 },
        { 2, 20 },
        { 3, 30 }
    };

    public static readonly string[] MensajesCorrectos =
    [
        "¡Excelente! ¡Lo lograste!",
        "¡Muy bien! ¡Sigue así!",
        "¡Correcto! ¡Eres muy inteligente!",
        "¡Genial! ¡Estás aprendiendo mucho!",
        "¡Fantástico! ¡Eres una estrella!"
    ];

    public static readonly string[] MensajesIncorrectos =
    [
        "¡Casi! Inténtalo de nuevo, tú puedes.",
        "No te rindas, ¡sigue intentando!",
        "¡Ánimo! La próxima lo lograrás.",
        "Equivocarse es parte de aprender, ¡sigue adelante!"
    ];
}
