-- ============================================================
-- EduApp - IE N° 2084
-- Script 09: Stored Procedures principales
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- SP 1: Obtener usuario para login (AuthService)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerUsuarioLogin
    @Correo VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        u.Id,
        u.Correo,
        u.PasswordHash,
        u.RolId,
        u.FechaCreacion,
        r.Nombre AS RolNombre,
        p.Nombre AS PerfilNombre,
        p.Apellido AS PerfilApellido,
        p.Grado,
        p.Seccion
    FROM Usuarios u
    INNER JOIN Roles   r ON u.RolId     = r.Id
    LEFT  JOIN Perfiles p ON p.UsuarioId = u.Id
    WHERE u.Correo = @Correo;
END
GO

-- ============================================================
-- SP 2: Obtener módulos activos para un grado (ModulosController)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerModulosPorGrado
    @Grado INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        m.Id,
        m.Nombre,
        m.Descripcion
    FROM GradoModulos gm
    INNER JOIN Modulos m ON gm.ModuloId = m.Id
    WHERE gm.Grado   = @Grado
      AND gm.Activo  = 1
    ORDER BY m.Nombre;
END
GO

-- ============================================================
-- SP 3: Obtener ejercicios por módulo, grado y nivel (MatematicaController / ComunicacionController)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerEjercicios
    @ModuloId INT,
    @Grado    INT,
    @Nivel    INT     = NULL,
    @Cantidad INT     = 10
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP (@Cantidad)
        e.Id,
        e.Pregunta,
        e.OpcionA,
        e.OpcionB,
        e.OpcionC,
        e.OpcionD,
        e.Nivel,
        e.Tema
    FROM Ejercicios e
    WHERE e.ModuloId = @ModuloId
      AND e.Grado    = @Grado
      AND (@Nivel IS NULL OR e.Nivel = @Nivel)
    ORDER BY NEWID();   -- orden aleatorio
END
GO

-- ============================================================
-- SP 4: Obtener un ejercicio por Id (para validar respuesta)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerEjercicioPorId
    @Id       INT,
    @ModuloId INT,
    @Grado    INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        e.Id,
        e.RespuestaCorrecta,
        e.Nivel,
        e.ModuloId,
        e.Grado
    FROM Ejercicios e
    WHERE e.Id       = @Id
      AND e.ModuloId = @ModuloId
      AND e.Grado    = @Grado;
END
GO

-- ============================================================
-- SP 5: Registrar puntaje (tras respuesta correcta)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_RegistrarPuntaje
    @UsuarioId INT,
    @ModuloId  INT,
    @Puntos    INT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Puntajes (UsuarioId, ModuloId, Puntaje, FechaRegistro)
    VALUES (@UsuarioId, @ModuloId, @Puntos, GETDATE());

    SELECT SCOPE_IDENTITY() AS NuevoId;
END
GO

-- ============================================================
-- SP 6: Obtener historial de puntajes de un alumno por módulo
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerPuntajes
    @UsuarioId INT,
    @ModuloId  INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        p.Id,
        m.Nombre AS Modulo,
        p.Puntaje,
        p.FechaRegistro
    FROM Puntajes p
    INNER JOIN Modulos m ON p.ModuloId = m.Id
    WHERE p.UsuarioId = @UsuarioId
      AND p.ModuloId  = @ModuloId
    ORDER BY p.FechaRegistro DESC;
END
GO

-- ============================================================
-- SP 7: Obtener puntaje total acumulado de un alumno por módulo
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerPuntajeTotal
    @UsuarioId INT,
    @ModuloId  INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ISNULL(SUM(Puntaje), 0) AS Total
    FROM Puntajes
    WHERE UsuarioId = @UsuarioId
      AND ModuloId  = @ModuloId;
END
GO

PRINT 'Stored Procedures creados correctamente.';
GO
