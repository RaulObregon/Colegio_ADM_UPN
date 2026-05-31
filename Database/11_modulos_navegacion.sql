-- ============================================================
-- EduApp - IE N° 2084
-- Script 11: Módulos de navegación + asignación por rol
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- TABLA: ModulosNav (ítems del menú lateral)
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ModulosNav' AND xtype='U')
BEGIN
    CREATE TABLE ModulosNav (
        Id          INT           NOT NULL IDENTITY(1,1),
        Nombre      VARCHAR(100)  NOT NULL,
        Componente  VARCHAR(100)  NULL,       -- nombre del componente Angular (ej: 'alm-matematica')
        Icono       VARCHAR(50)   NULL,       -- clase CSS del icono (ej: 'pi pi-book')
        Ruta        VARCHAR(200)  NULL,       -- ruta Angular (ej: '/matematica')
        Orden       INT           NOT NULL DEFAULT 0,
        PadreId     INT           NULL,
        Activo      BIT           NOT NULL DEFAULT 1,
        CONSTRAINT PK_ModulosNav       PRIMARY KEY (Id),
        CONSTRAINT FK_ModulosNav_Padre FOREIGN KEY (PadreId) REFERENCES ModulosNav(Id)
    );
    PRINT 'Tabla ModulosNav creada.';
END
GO

-- ============================================================
-- TABLA: RolModuloNav (qué módulos de navegación ve cada rol)
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='RolModuloNav' AND xtype='U')
BEGIN
    CREATE TABLE RolModuloNav (
        Id          INT NOT NULL IDENTITY(1,1),
        RolId       INT NOT NULL,
        ModuloNavId INT NOT NULL,
        Activo      BIT NOT NULL DEFAULT 1,
        CONSTRAINT PK_RolModuloNav          PRIMARY KEY (Id),
        CONSTRAINT FK_RolModuloNav_Rol      FOREIGN KEY (RolId)       REFERENCES Roles(Id),
        CONSTRAINT FK_RolModuloNav_ModuloNav FOREIGN KEY (ModuloNavId) REFERENCES ModulosNav(Id),
        CONSTRAINT UQ_RolModuloNav          UNIQUE (RolId, ModuloNavId)
    );
    PRINT 'Tabla RolModuloNav creada.';
END
GO

-- ============================================================
-- SEED: Módulos de navegación
-- ============================================================
IF NOT EXISTS (SELECT 1 FROM ModulosNav)
BEGIN
    -- Módulos compartidos
    INSERT INTO ModulosNav (Nombre, Componente, Icono, Ruta, Orden, PadreId) VALUES
        ('Dashboard',   'dashboard',   'pi pi-home',   '/dashboard',   1, NULL),
        ('Mi Perfil',   'perfil',      'pi pi-user',   '/perfil',      99, NULL);

    -- Módulos de estudiante
    INSERT INTO ModulosNav (Nombre, Componente, Icono, Ruta, Orden, PadreId) VALUES
        ('Cursos',       NULL,                NULL,              NULL,              2, NULL),
        ('Matemática',   'alm-matematica',    'pi pi-calculator', '/matematica',    1, 3),
        ('Comunicación', 'alm-comunicacion',  'pi pi-comment',    '/comunicacion',  2, 3),
        ('Mis Puntajes', 'alm-puntajes',      'pi pi-star',       '/puntajes',      3, NULL);

    -- Módulos de docente
    INSERT INTO ModulosNav (Nombre, Componente, Icono, Ruta, Orden, PadreId) VALUES
        ('Gestionar Ejercicios', 'doc-ejercicios', 'pi pi-pencil',  '/docente/ejercicios', 2, NULL),
        ('Ver Puntajes',         'doc-puntajes',   'pi pi-chart-bar', '/docente/puntajes', 3, NULL);

    -- Módulos de admin
    INSERT INTO ModulosNav (Nombre, Componente, Icono, Ruta, Orden, PadreId) VALUES
        ('Gestionar Usuarios',  'adm-usuarios',   'pi pi-users',  '/admin/usuarios',   2, NULL),
        ('Gestionar Módulos',   'adm-modulos',    'pi pi-th-large', '/admin/modulos',  3, NULL),
        ('Configuración',       'adm-config',     'pi pi-cog',    '/admin/config',     4, NULL);

    PRINT 'Módulos de navegación insertados.';
END
GO

-- ============================================================
-- SEED: Asignación de módulos por rol
-- ============================================================
IF NOT EXISTS (SELECT 1 FROM RolModuloNav)
BEGIN
    -- Admin (RolId=1): Dashboard, Mi Perfil, Gestionar Usuarios, Gestionar Módulos, Configuración
    INSERT INTO RolModuloNav (RolId, ModuloNavId) VALUES
        (1, 1), (1, 2), (1, 9), (1, 10), (1, 11);

    -- Docente (RolId=2): Dashboard, Mi Perfil, Gestionar Ejercicios, Ver Puntajes
    INSERT INTO RolModuloNav (RolId, ModuloNavId) VALUES
        (2, 1), (2, 2), (2, 7), (2, 8);

    -- Estudiante (RolId=3): Dashboard, Mi Perfil, Cursos, Matemática, Comunicación, Mis Puntajes
    INSERT INTO RolModuloNav (RolId, ModuloNavId) VALUES
        (3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (3, 6);

    PRINT 'Asignaciones de módulos por rol insertadas.';
END
GO

-- Verificar
SELECT r.Nombre AS Rol, mn.Nombre AS Modulo, mn.Componente, mn.Ruta
FROM RolModuloNav rmn
INNER JOIN Roles r       ON rmn.RolId       = r.Id
INNER JOIN ModulosNav mn ON rmn.ModuloNavId = mn.Id
WHERE rmn.Activo = 1
ORDER BY r.Nombre, mn.Orden;
GO
