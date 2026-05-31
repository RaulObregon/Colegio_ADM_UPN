namespace EduApp.DTO;

public class RespuestaDTO<T>
{
    public bool Success { get; set; }
    public string Message { get; set; } = string.Empty;
    public T? Data { get; set; }

    public static RespuestaDTO<T> Ok(T data, string message = "Operación exitosa") =>
        new() { Success = true, Message = message, Data = data };

    public static RespuestaDTO<T> Error(string message) =>
        new() { Success = false, Message = message };
}
