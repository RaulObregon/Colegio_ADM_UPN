-- ============================================================
-- EduApp - IE N° 2084
-- Script 04: Ejercicios de Comunicación (1° de primaria)
-- ModuloId = 2
-- Niveles: 1=fácil, 2=medio, 3=difícil
-- ============================================================

USE EduAppDB;
GO

DECLARE @ModuloComunicacion INT = 2;

-- ============================================================
-- NIVEL 1 — FÁCIL
-- ============================================================

-- Palabras y vocabulario básico
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloComunicacion, '¿Cuál de estas palabras es un animal?',          'Mesa',  'Perro', 'Casa', 'Lápiz', 'B', 1, 'Vocabulario'),
(@ModuloComunicacion, '¿Cuál de estas palabras es una fruta?',          'Silla', 'Libro', 'Mango', 'Puerta', 'C', 1, 'Vocabulario'),
(@ModuloComunicacion, '¿Cuál es el opuesto de "grande"?',               'Alto',  'Gordo', 'Pequeño', 'Rápido', 'C', 1, 'Antónimos'),
(@ModuloComunicacion, '¿Cuál es el opuesto de "frío"?',                 'Helado','Templado','Caliente','Húmedo', 'C', 1, 'Antónimos'),
(@ModuloComunicacion, '¿Cuál es el opuesto de "día"?',                  'Sol',   'Tarde', 'Noche', 'Mañana', 'C', 1, 'Antónimos');

-- Letras y sílabas
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloComunicacion, '¿Cuántas sílabas tiene la palabra "gato"?',       '1', '2', '3', '4', 'B', 1, 'Sílabas'),
(@ModuloComunicacion, '¿Cuántas sílabas tiene la palabra "mariposa"?',   '2', '3', '4', '5', 'C', 1, 'Sílabas'),
(@ModuloComunicacion, '¿Cuántas sílabas tiene la palabra "sol"?',        '1', '2', '3', '4', 'A', 1, 'Sílabas'),
(@ModuloComunicacion, '¿Con qué letra empieza la palabra "árbol"?',      'E',  'O',  'A',  'I',  'C', 1, 'Abecedario'),
(@ModuloComunicacion, '¿Con qué letra termina la palabra "camión"?',     'o',  'n',  'm',  'a',  'B', 1, 'Abecedario');

-- ============================================================
-- NIVEL 2 — MEDIO
-- ============================================================

-- Sinónimos
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloComunicacion, '¿Cuál es un sinónimo de "feliz"?',               'Triste', 'Contento', 'Enojado', 'Cansado', 'B', 2, 'Sinónimos'),
(@ModuloComunicacion, '¿Cuál es un sinónimo de "bonito"?',              'Feo',    'Horrible',  'Lindo',   'Oscuro',  'C', 2, 'Sinónimos'),
(@ModuloComunicacion, '¿Cuál es un sinónimo de "rápido"?',              'Lento',  'Veloz',     'Pesado',  'Quieto',  'B', 2, 'Sinónimos');

-- Ordenamiento de oraciones
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloComunicacion,
    '¿Cuál es el orden correcto?: leche / toma / El niño',
    'leche toma El niño',
    'El niño toma leche',
    'toma El niño leche',
    'leche El niño toma',
    'B', 2, 'Oraciones'),
(@ModuloComunicacion,
    '¿Cuál es el orden correcto?: en / La gata / duerme / el sofá',
    'duerme La gata en el sofá',
    'el sofá La gata duerme en',
    'La gata duerme en el sofá',
    'en La gata el sofá duerme',
    'C', 2, 'Oraciones'),
(@ModuloComunicacion,
    '¿Cuál es el orden correcto?: juega / con / El perro / la pelota',
    'con la pelota El perro juega',
    'El perro juega con la pelota',
    'juega El perro con la pelota',
    'la pelota con juega El perro',
    'B', 2, 'Oraciones');

-- ============================================================
-- NIVEL 3 — DIFÍCIL
-- ============================================================

-- Comprensión lectora
INSERT INTO Ejercicios (ModuloId, Pregunta, OpcionA, OpcionB, OpcionC, OpcionD, RespuestaCorrecta, Nivel, Tema) VALUES
(@ModuloComunicacion,
    'Lee: "María fue al mercado y compró manzanas, peras y uvas." ¿Qué compró María?',
    'Verduras',
    'Frutas',
    'Dulces',
    'Juguetes',
    'B', 3, 'Comprensión lectora'),
(@ModuloComunicacion,
    'Lee: "El sol salió por la mañana y los niños salieron a jugar al parque." ¿A dónde fueron los niños?',
    'A la escuela',
    'A la playa',
    'Al parque',
    'A la tienda',
    'C', 3, 'Comprensión lectora'),
(@ModuloComunicacion,
    'Lee: "Pedro tiene un perro llamado Toby. Toby es café y le gusta correr." ¿De qué color es Toby?',
    'Negro',
    'Blanco',
    'Café',
    'Gris',
    'C', 3, 'Comprensión lectora'),
(@ModuloComunicacion,
    'Lee: "Ana estudia todos los días porque quiere ser doctora." ¿Por qué estudia Ana?',
    'Porque le obligan',
    'Porque quiere ser doctora',
    'Porque no tiene nada que hacer',
    'Porque su mamá le pide',
    'B', 3, 'Comprensión lectora'),
(@ModuloComunicacion,
    'Lee: "Llovió mucho y Juan no pudo salir a jugar. Se quedó en casa leyendo un libro." ¿Qué hizo Juan en casa?',
    'Vio televisión',
    'Durmió',
    'Leyó un libro',
    'Comió',
    'C', 3, 'Comprensión lectora');

GO
