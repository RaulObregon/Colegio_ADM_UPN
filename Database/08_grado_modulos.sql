-- ============================================================
-- EduApp - IE N° 2084
-- Script 08: Agregar Grado a Ejercicios + tabla GradoModulos
-- ============================================================

USE EduAppDB;
GO

-- 1. Agregar columna Grado a Ejercicios (los existentes son de 1° grado)
IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('Ejercicios') AND name = 'Grado')
BEGIN
    ALTER TABLE Ejercicios ADD Grado INT NOT NULL DEFAULT 1;
    PRINT 'Columna Grado agregada a Ejercicios.';
END
GO

-- 2. Crear tabla GradoModulos (qué módulos ve cada grado, configurable por admin)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='GradoModulos' AND xtype='U')
BEGIN
    CREATE TABLE GradoModulos (
        Id       INT  NOT NULL IDENTITY(1,1),
        Grado    INT  NOT NULL,
        ModuloId INT  NOT NULL,
        Activo   BIT  NOT NULL DEFAULT 1,
        CONSTRAINT PK_GradoModulos         PRIMARY KEY (Id),
        CONSTRAINT FK_GradoModulos_Modulo  FOREIGN KEY (ModuloId) REFERENCES Modulos(Id),
        CONSTRAINT UQ_GradoModulos         UNIQUE (Grado, ModuloId),
        CONSTRAINT CK_GradoModulos_Grado   CHECK (Grado BETWEEN 1 AND 6)
    );
    PRINT 'Tabla GradoModulos creada.';
END
GO

-- 3. Seed: por defecto todos los grados tienen Matemática y Comunicación
--    El admin puede desactivar (Activo=0) o agregar más módulos después
IF NOT EXISTS (SELECT 1 FROM GradoModulos)
BEGIN
    INSERT INTO GradoModulos (Grado, ModuloId, Activo) VALUES
    (1, 1, 1), (1, 2, 1),   -- 1° Primaria
    (2, 1, 1), (2, 2, 1),   -- 2° Primaria
    (3, 1, 1), (3, 2, 1),   -- 3° Primaria
    (4, 1, 1), (4, 2, 1),   -- 4° Primaria
    (5, 1, 1), (5, 2, 1),   -- 5° Primaria
    (6, 1, 1), (6, 2, 1);   -- 6° Primaria
    PRINT 'Módulos asignados a todos los grados.';
END
GO

-- Verificar resultado
SELECT
    gm.Grado,
    m.Nombre AS Modulo,
    CASE WHEN gm.Activo = 1 THEN 'Activo' ELSE 'Inactivo' END AS Estado
FROM GradoModulos gm
INNER JOIN Modulos m ON gm.ModuloId = m.Id
ORDER BY gm.Grado, m.Nombre;
GO
