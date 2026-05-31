-- ============================================================
-- EduApp - IE N° 2084
-- Script 03: Ejercicios de Matemática (1° de primaria)
-- ModuloId = 1
-- Niveles: 1=fácil, 2=medio, 3=difícil
-- ============================================================

USE EduAppDB;
GO

DECLARE @ModuloMatematica INT = 1;

-- ============================================================
-- NIVEL 1 — FÁCIL
-- ============================================================

-- Suma básica
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloMatematica, '¿Cuánto es 2 + 3?',          '4', '5', '6', '7',  'B', 1, 'Suma'),
(@ModuloMatematica, '¿Cuánto es 1 + 4?',          '3', '4', '5', '6',  'C', 1, 'Suma'),
(@ModuloMatematica, '¿Cuánto es 3 + 3?',          '5', '6', '7', '8',  'B', 1, 'Suma'),
(@ModuloMatematica, '¿Cuánto es 5 + 2?',          '6', '7', '8', '9',  'B', 1, 'Suma'),
(@ModuloMatematica, '¿Cuánto es 4 + 4?',          '6', '7', '8', '9',  'C', 1, 'Suma');

-- Resta básica
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloMatematica, '¿Cuánto es 5 - 2?',          '1', '2', '3', '4',  'C', 1, 'Resta'),
(@ModuloMatematica, '¿Cuánto es 8 - 3?',          '4', '5', '6', '7',  'B', 1, 'Resta'),
(@ModuloMatematica, '¿Cuánto es 7 - 4?',          '2', '3', '4', '5',  'B', 1, 'Resta'),
(@ModuloMatematica, '¿Cuánto es 9 - 6?',          '2', '3', '4', '5',  'B', 1, 'Resta'),
(@ModuloMatematica, '¿Cuánto es 6 - 1?',          '3', '4', '5', '6',  'C', 1, 'Resta');

-- Comparación de cantidades
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloMatematica, '¿Qué número es mayor: 7 u 4?',        '4', '7', 'Son iguales', 'Ninguno', 'B', 1, 'Comparación'),
(@ModuloMatematica, '¿Qué número es menor: 3 o 8?',        '8', '3', 'Son iguales', 'Ninguno', 'B', 1, 'Comparación'),
(@ModuloMatematica, '¿Cuál es el número más grande: 2, 5 o 9?', '2', '5', '9', 'Todos iguales', 'C', 1, 'Comparación');

-- ============================================================
-- NIVEL 2 — MEDIO
-- ============================================================

-- Multiplicación simple
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloMatematica, '¿Cuánto es 2 × 3?',          '4', '5', '6', '7',  'C', 2, 'Multiplicación'),
(@ModuloMatematica, '¿Cuánto es 4 × 2?',          '6', '7', '8', '9',  'C', 2, 'Multiplicación'),
(@ModuloMatematica, '¿Cuánto es 3 × 3?',          '6', '7', '8', '9',  'D', 2, 'Multiplicación'),
(@ModuloMatematica, '¿Cuánto es 5 × 2?',          '8', '9', '10', '11', 'C', 2, 'Multiplicación');

-- Series numéricas
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloMatematica, '¿Qué número sigue en la serie: 2, 4, 6, ___?',     '7', '8', '9', '10', 'B', 2, 'Series numéricas'),
(@ModuloMatematica, '¿Qué número sigue en la serie: 5, 10, 15, ___?',   '18', '19', '20', '21', 'C', 2, 'Series numéricas'),
(@ModuloMatematica, '¿Qué número sigue en la serie: 1, 3, 5, ___?',     '6', '7', '8', '9', 'B', 2, 'Series numéricas'),
(@ModuloMatematica, '¿Qué número falta: 10, ___, 30, 40?',              '15', '20', '25', '18', 'B', 2, 'Series numéricas');

-- ============================================================
-- NIVEL 3 — DIFÍCIL
-- ============================================================

-- Problemas lógicos
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloMatematica, 'Ana tiene 5 manzanas y le regala 2 a su amiga. ¿Cuántas le quedan?', '2', '3', '4', '5', 'B', 3, 'Problemas'),
(@ModuloMatematica, 'En una caja hay 8 lápices. Pedro saca 3. ¿Cuántos quedan en la caja?', '4', '5', '6', '7', 'B', 3, 'Problemas'),
(@ModuloMatematica, 'Luis tiene 4 soles y gana 6 más. ¿Cuántos soles tiene ahora?',         '8', '9', '10', '11', 'C', 3, 'Problemas'),
(@ModuloMatematica, 'En un salón hay 3 filas con 5 sillas cada una. ¿Cuántas sillas hay en total?', '12', '13', '15', '14', 'C', 3, 'Problemas');

GO
