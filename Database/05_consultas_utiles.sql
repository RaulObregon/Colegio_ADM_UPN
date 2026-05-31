-- ============================================================
-- EduApp - IE N° 2084
-- Script 05: Consultas útiles para verificar y administrar datos
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- VERIFICACIÓN GENERAL
-- ============================================================

-- Ver todos los usuarios con su rol
SELECT
    u.Id,
    u.Correo,
    r.Nombre AS Rol,
    u.FechaCreacion
FROM Usuarios u
INNER JOIN Roles r ON u.RolId = r.Id;

-- Ver todos los ejercicios de Matemática
SELECT
    e.Id,
    e.Tema,
    e.Nivel,
    e.Pregunta,
    e.RespuestaCorrecta
FROM Ejercicios e
INNER JOIN Modulos m ON e.ModuloId = m.Id
WHERE m.Nombre = 'Matemática'
ORDER BY e.Nivel, e.Tema;

-- Ver todos los ejercicios de Comunicación
SELECT
    e.Id,
    e.Tema,
    e.Nivel,
    e.Pregunta,
    e.RespuestaCorrecta
FROM Ejercicios e
INNER JOIN Modulos m ON e.ModuloId = m.Id
WHERE m.Nombre = 'Comunicación'
ORDER BY e.Nivel, e.Tema;

-- Contar ejercicios por módulo y nivel
SELECT
    m.Nombre AS Modulo,
    e.Nivel,
    COUNT(*) AS TotalEjercicios
FROM Ejercicios e
INNER JOIN Modulos m ON e.ModuloId = m.Id
GROUP BY m.Nombre, e.Nivel
ORDER BY m.Nombre, e.Nivel;

-- ============================================================
-- PUNTAJES
-- ============================================================

-- Ver ranking de puntajes por módulo
SELECT
    u.Correo,
    m.Nombre AS Modulo,
    p.Puntaje,
    p.FechaRegistro
FROM Puntajes p
INNER JOIN Usuarios u ON p.UsuarioId = u.Id
INNER JOIN Modulos  m ON p.ModuloId  = m.Id
ORDER BY m.Nombre, p.Puntaje DESC;

-- Puntaje máximo por usuario en cada módulo
SELECT
    u.Correo,
    m.Nombre AS Modulo,
    MAX(p.Puntaje) AS MejorPuntaje
FROM Puntajes p
INNER JOIN Usuarios u ON p.UsuarioId = u.Id
INNER JOIN Modulos  m ON p.ModuloId  = m.Id
GROUP BY u.Correo, m.Nombre
ORDER BY m.Nombre, MejorPuntaje DESC;

-- ============================================================
-- ADMINISTRACIÓN
-- ============================================================

-- Cambiar contraseña de un usuario (reemplazar el hash generado por BCrypt)
-- UPDATE Usuarios
-- SET PasswordHash = '$2a$11$NuevoHashGeneradoPorBCrypt'
-- WHERE Correo = 'correo@ejemplo.pe';

-- Agregar un nuevo usuario estudiante
-- INSERT INTO Usuarios (Correo, PasswordHash, RolId)
-- VALUES ('nuevo@ie2084.pe', '$2a$11$HashAqui', 3);

-- Eliminar los puntajes de un usuario (para reiniciar su progreso)
-- DELETE FROM Puntajes WHERE UsuarioId = (SELECT Id FROM Usuarios WHERE Correo = 'correo@ejemplo.pe');

-- Ver ejercicios por tema específico
-- SELECT * FROM Ejercicios WHERE Tema = 'Comprensión lectora' ORDER BY Nivel;
