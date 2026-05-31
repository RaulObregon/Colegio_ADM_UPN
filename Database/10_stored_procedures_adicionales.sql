-- ============================================================
-- EduApp - IE N° 2084
-- Script 10: Stored Procedures adicionales
-- Reemplazan queries SQL directas en la capa DAL
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- SP 8: Obtener un usuario por Id
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerUsuarioPorId
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        Id,
        Correo,
        PasswordHash,
        RolId,
        FechaCreacion
    FROM Usuarios
    WHERE Id = @Id;
END
GO

-- ============================================================
-- SP 9: Obtener el grado de un alumno desde su perfil
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerGradoAlumno
    @UsuarioId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Grado
    FROM Perfiles
    WHERE UsuarioId = @UsuarioId;
END
GO

PRINT 'Stored Procedures adicionales creados correctamente.';
GO
