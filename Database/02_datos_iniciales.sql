-- ============================================================
-- EduApp - IE N° 2084
-- Script 02: Datos iniciales (roles, módulos, usuarios de prueba)
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- ROLES
-- ============================================================
IF NOT EXISTS (SELECT 1 FROM Roles)
BEGIN
    INSERT INTO Roles (Id, Nombre) VALUES
        (1, 'admin'),
        (2, 'docente'),
        (3, 'estudiante');
END
GO

-- ============================================================
-- MÓDULOS
-- ============================================================
IF NOT EXISTS (SELECT 1 FROM Modulos)
BEGIN
    INSERT INTO Modulos (Nombre, Descripcion) VALUES
        ('Matemática',    'Operaciones básicas y problemas lógicos para 1° de primaria'),
        ('Comunicación',  'Comprensión lectora y vocabulario para 1° de primaria');
END
GO

-- ============================================================
-- USUARIOS DE PRUEBA
-- Contraseñas hasheadas con BCrypt (password plano: ver comentario)
--
-- admin@eduapp.pe        → password: Admin123!
-- docente@ie2084.pe      → password: Docente123!
-- alumno@ie2084.pe       → password: Alumno123!
--
-- Para generar un nuevo hash usa:
--   BCrypt.Net.BCrypt.HashPassword("tuPassword")
-- ============================================================
IF NOT EXISTS (SELECT 1 FROM Usuarios)
BEGIN
    INSERT INTO Usuarios (Correo, PasswordHash, RolId) VALUES
    (
        'admin@eduapp.pe',
        '$2a$11$rGBSPgzfTZ8hbp2VTMJ6uOo4yNE0yX3Nmu1lCIiB1BSamx5Dol5Ey',
        1  -- admin
    ),
    (
        'docente@ie2084.pe',
        '$2a$11$9KQv6U1xJUON5lpCF3qz3eFwW4ZgFQT7vE3aH2KopNbbLhcvT3lRG',
        2  -- docente
    ),
    (
        'alumno@ie2084.pe',
        '$2a$11$sMWlbY3lbzHsQ5qFhSyExOcHEe7oBSL1jAqrqJhLBi3tUqXfXsWYi',
        3  -- estudiante
    );
END
GO
