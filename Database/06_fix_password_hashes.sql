-- Actualiza los hashes reales generados con BCrypt.Net-Next
USE EduAppDB;
GO

UPDATE Usuarios
SET PasswordHash = '$2a$11$k4SjuhM0lkATabd36VePE.GsVsuLemPAM0CU3joOpdMTUf.m16ZgK'
WHERE Correo = 'admin@eduapp.pe';

UPDATE Usuarios
SET PasswordHash = '$2a$11$oIRh4aFyGCtODfuFmryTqe1rYVdYidbelVJKSr70v8QdsL3fy2C9S'
WHERE Correo = 'docente@ie2084.pe';

UPDATE Usuarios
SET PasswordHash = '$2a$11$sVEllhpJwBd0hYFdHnnXA.REgalB72lnxP241rhXZOSiAufQzUmZu'
WHERE Correo = 'alumno@ie2084.pe';

-- Verificar
SELECT Correo, LEN(PasswordHash) AS LargoHash, LEFT(PasswordHash, 7) AS Inicio
FROM Usuarios;
