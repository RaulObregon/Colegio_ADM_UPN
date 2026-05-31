-- ============================================================
-- EduApp - IE N° 2084
-- Script 12: Parámetros del sistema (configurables por superadmin)
-- ============================================================

USE EduAppDB;
GO

-- ============================================================
-- TABLA: ParametrosSistema
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ParametrosSistema' AND xtype='U')
BEGIN
    CREATE TABLE ParametrosSistema (
        Id          INT            NOT NULL IDENTITY(1,1),
        Clave       VARCHAR(100)   NOT NULL,
        Valor       NVARCHAR(500)  NOT NULL,
        Descripcion VARCHAR(255)   NULL,
        Grupo       VARCHAR(50)    NOT NULL DEFAULT 'general',
        Activo      BIT            NOT NULL DEFAULT 1,
        CONSTRAINT PK_ParametrosSistema       PRIMARY KEY (Id),
        CONSTRAINT UQ_ParametrosSistema_Clave UNIQUE (Clave)
    );
    PRINT 'Tabla ParametrosSistema creada.';
END
GO

-- ============================================================
-- SEED: Parámetros iniciales
-- ============================================================
IF NOT EXISTS (SELECT 1 FROM ParametrosSistema)
BEGIN
    INSERT INTO ParametrosSistema (Clave, Valor, Descripcion, Grupo) VALUES
    -- Puntos por nivel
    ('puntos_nivel_1',  '10', 'Puntos otorgados por respuesta correcta nivel fácil',    'puntos'),
    ('puntos_nivel_2',  '20', 'Puntos otorgados por respuesta correcta nivel medio',    'puntos'),
    ('puntos_nivel_3',  '30', 'Puntos otorgados por respuesta correcta nivel difícil',  'puntos'),

    -- Cantidad de ejercicios
    ('ejercicios_por_sesion', '10', 'Cantidad de ejercicios por defecto en una sesión', 'ejercicios'),

    -- Mensajes motivacionales (correctos)
    ('msg_correcto_1', '¡Excelente! ¡Lo lograste!',             'Mensaje al responder correctamente', 'mensajes_correctos'),
    ('msg_correcto_2', '¡Muy bien! ¡Sigue así!',               'Mensaje al responder correctamente', 'mensajes_correctos'),
    ('msg_correcto_3', '¡Correcto! ¡Eres muy inteligente!',    'Mensaje al responder correctamente', 'mensajes_correctos'),
    ('msg_correcto_4', '¡Genial! ¡Estás aprendiendo mucho!',   'Mensaje al responder correctamente', 'mensajes_correctos'),
    ('msg_correcto_5', '¡Fantástico! ¡Eres una estrella!',     'Mensaje al responder correctamente', 'mensajes_correctos'),

    -- Mensajes motivacionales (incorrectos)
    ('msg_incorrecto_1', '¡Casi! Inténtalo de nuevo, tú puedes.',         'Mensaje al responder incorrectamente', 'mensajes_incorrectos'),
    ('msg_incorrecto_2', 'No te rindas, ¡sigue intentando!',              'Mensaje al responder incorrectamente', 'mensajes_incorrectos'),
    ('msg_incorrecto_3', '¡Ánimo! La próxima lo lograrás.',               'Mensaje al responder incorrectamente', 'mensajes_incorrectos'),
    ('msg_incorrecto_4', 'Equivocarse es parte de aprender, ¡sigue adelante!', 'Mensaje al responder incorrectamente', 'mensajes_incorrectos');

    PRINT 'Parámetros del sistema insertados.';
END
GO

-- Verificar
SELECT Grupo, Clave, Valor, Descripcion FROM ParametrosSistema ORDER BY Grupo, Clave;
GO
