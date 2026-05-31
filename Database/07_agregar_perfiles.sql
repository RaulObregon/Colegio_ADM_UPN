-- ============================================================
-- EduApp - IE N° 2084
-- Script 07: Agregar tabla Perfiles
-- ============================================================

USE EduAppDB;
GO

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Perfiles' AND xtype='U')
BEGIN
    CREATE TABLE Perfiles (
        Id        INT          NOT NULL IDENTITY(1,1),
        UsuarioId INT          NOT NULL,
        Nombre    VARCHAR(100) NOT NULL,
        Apellido  VARCHAR(100) NOT NULL,
        Grado     INT          NULL,    -- Solo estudiantes: 1 al 6
        Seccion   CHAR(1)      NULL,    -- Solo estudiantes: 'A','B','C'
        CONSTRAINT PK_Perfiles          PRIMARY KEY (Id),
        CONSTRAINT FK_Perfiles_Usuario  FOREIGN KEY (UsuarioId) REFERENCES Usuarios(Id),
        CONSTRAINT UQ_Perfiles_Usuario  UNIQUE (UsuarioId),
        CONSTRAINT CK_Perfiles_Grado    CHECK (Grado IS NULL OR Grado BETWEEN 1 AND 6),
        CONSTRAINT CK_Perfiles_Seccion  CHECK (Seccion IS NULL OR Seccion IN ('A','B','C','D','E'))
    );
    PRINT 'Tabla Perfiles creada correctamente.';
END
ELSE
BEGIN
    PRINT 'La tabla Perfiles ya existe.';
END
GO

-- Perfiles de los usuarios de prueba
INSERT INTO Perfiles (UsuarioId, Nombre, Apellido, Grado, Seccion)
SELECT u.Id, 'Admin', 'EduApp', NULL, NULL
FROM Usuarios u WHERE u.Correo = 'admin@eduapp.pe'
AND NOT EXISTS (SELECT 1 FROM Perfiles WHERE UsuarioId = u.Id);

INSERT INTO Perfiles (UsuarioId, Nombre, Apellido, Grado, Seccion)
SELECT u.Id, 'María', 'García', NULL, NULL
FROM Usuarios u WHERE u.Correo = 'docente@ie2084.pe'
AND NOT EXISTS (SELECT 1 FROM Perfiles WHERE UsuarioId = u.Id);

INSERT INTO Perfiles (UsuarioId, Nombre, Apellido, Grado, Seccion)
SELECT u.Id, 'Alumno', 'Demo', 1, 'A'
FROM Usuarios u WHERE u.Correo = 'alumno@ie2084.pe'
AND NOT EXISTS (SELECT 1 FROM Perfiles WHERE UsuarioId = u.Id);
GO

-- Verificar
SELECT u.Correo, p.Nombre, p.Apellido, p.Grado, p.Seccion
FROM Perfiles p
INNER JOIN Usuarios u ON p.UsuarioId = u.Id;
GO
