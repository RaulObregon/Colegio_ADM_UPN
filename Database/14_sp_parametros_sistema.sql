-- ============================================================
-- EduApp - IE N° 2084
-- Script 14: SPs para Parámetros del Sistema
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- SP: Listar todos los parámetros (admin)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ListarParametros
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Clave, Valor, Descripcion, Grupo, Activo
    FROM ParametrosSistema
    ORDER BY Grupo, Clave;
END
GO

-- ============================================================
-- SP: Obtener parámetro por clave
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerParametro
    @Clave VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Clave, Valor, Descripcion, Grupo, Activo
    FROM ParametrosSistema
    WHERE Clave = @Clave AND Activo = 1;
END
GO

-- ============================================================
-- SP: Obtener parámetros por grupo
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerParametrosPorGrupo
    @Grupo VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Clave, Valor, Descripcion, Grupo, Activo
    FROM ParametrosSistema
    WHERE Grupo = @Grupo AND Activo = 1
    ORDER BY Clave;
END
GO

-- ============================================================
-- SP: Agregar parámetro
-- ============================================================
CREATE OR ALTER PROCEDURE sp_AgregarParametro
    @Clave       VARCHAR(100),
    @Valor       NVARCHAR(500),
    @Descripcion VARCHAR(255) = NULL,
    @Grupo       VARCHAR(50)  = 'general'
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO ParametrosSistema (Clave, Valor, Descripcion, Grupo)
    VALUES (@Clave, @Valor, @Descripcion, @Grupo);

    SELECT SCOPE_IDENTITY() AS Id;
END
GO

-- ============================================================
-- SP: Modificar parámetro
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ModificarParametro
    @Id          INT,
    @Valor       NVARCHAR(500),
    @Descripcion VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ParametrosSistema
    SET Valor       = @Valor,
        Descripcion = ISNULL(@Descripcion, Descripcion)
    WHERE Id = @Id;
END
GO

-- ============================================================
-- SP: Eliminar (desactivar) parámetro
-- ============================================================
CREATE OR ALTER PROCEDURE sp_EliminarParametro
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ParametrosSistema SET Activo = 0 WHERE Id = @Id;
END
GO

PRINT 'SPs de ParametrosSistema creados correctamente.';
GO
