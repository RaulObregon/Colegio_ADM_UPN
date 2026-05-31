-- ============================================================
-- EduApp - IE N° 2084
-- Script 13: SPs para Módulos de Navegación
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- SP: Listar módulos de navegación por rol (usado en login)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ObtenerModulosNavPorRol
    @RolId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        mn.Id,
        mn.Nombre,
        mn.Componente,
        mn.Icono,
        mn.Ruta,
        mn.Orden,
        mn.PadreId
    FROM RolModuloNav rmn
    INNER JOIN ModulosNav mn ON rmn.ModuloNavId = mn.Id
    WHERE rmn.RolId  = @RolId
      AND rmn.Activo = 1
      AND mn.Activo  = 1
    ORDER BY mn.Orden;
END
GO

-- ============================================================
-- SP: Listar todos los módulos de navegación (admin)
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ListarModulosNav
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Nombre, Componente, Icono, Ruta, Orden, PadreId, Activo
    FROM ModulosNav
    ORDER BY Orden;
END
GO

-- ============================================================
-- SP: Agregar módulo de navegación
-- ============================================================
CREATE OR ALTER PROCEDURE sp_AgregarModuloNav
    @Nombre     VARCHAR(100),
    @Componente VARCHAR(100) = NULL,
    @Icono      VARCHAR(50)  = NULL,
    @Ruta       VARCHAR(200) = NULL,
    @Orden      INT          = 0,
    @PadreId    INT          = NULL
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO ModulosNav (Nombre, Componente, Icono, Ruta, Orden, PadreId)
    VALUES (@Nombre, @Componente, @Icono, @Ruta, @Orden, @PadreId);

    SELECT SCOPE_IDENTITY() AS Id;
END
GO

-- ============================================================
-- SP: Modificar módulo de navegación
-- ============================================================
CREATE OR ALTER PROCEDURE sp_ModificarModuloNav
    @Id         INT,
    @Nombre     VARCHAR(100),
    @Componente VARCHAR(100) = NULL,
    @Icono      VARCHAR(50)  = NULL,
    @Ruta       VARCHAR(200) = NULL,
    @Orden      INT          = 0,
    @PadreId    INT          = NULL,
    @Activo     BIT          = 1
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ModulosNav
    SET Nombre     = @Nombre,
        Componente = @Componente,
        Icono      = @Icono,
        Ruta       = @Ruta,
        Orden      = @Orden,
        PadreId    = @PadreId,
        Activo     = @Activo
    WHERE Id = @Id;
END
GO

-- ============================================================
-- SP: Eliminar (desactivar) módulo de navegación
-- ============================================================
CREATE OR ALTER PROCEDURE sp_EliminarModuloNav
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ModulosNav SET Activo = 0 WHERE Id = @Id;
END
GO

-- ============================================================
-- SP: Asignar módulo de navegación a un rol
-- ============================================================
CREATE OR ALTER PROCEDURE sp_AsignarModuloNavRol
    @RolId      INT,
    @ModuloNavId INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM RolModuloNav WHERE RolId = @RolId AND ModuloNavId = @ModuloNavId)
        UPDATE RolModuloNav SET Activo = 1 WHERE RolId = @RolId AND ModuloNavId = @ModuloNavId;
    ELSE
        INSERT INTO RolModuloNav (RolId, ModuloNavId) VALUES (@RolId, @ModuloNavId);
END
GO

-- ============================================================
-- SP: Quitar módulo de navegación de un rol
-- ============================================================
CREATE OR ALTER PROCEDURE sp_QuitarModuloNavRol
    @RolId       INT,
    @ModuloNavId INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE RolModuloNav SET Activo = 0 WHERE RolId = @RolId AND ModuloNavId = @ModuloNavId;
END
GO

PRINT 'SPs de ModulosNav creados correctamente.';
GO
