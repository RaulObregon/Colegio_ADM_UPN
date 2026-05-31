-- ============================================================
-- EduApp - IE N° 2084
-- Script 01: Crear base de datos y tablas
-- ============================================================

-- Crear la base de datos si no existe
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'EduAppDB')
BEGIN
    CREATE DATABASE EduAppDB;
END
GO

USE EduAppDB;
GO

-- ============================================================
-- TABLA: Roles
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Roles' AND xtype='U')
BEGIN
    CREATE TABLE Roles (
        Id    INT          NOT NULL,
        Nombre VARCHAR(50) NOT NULL,
        CONSTRAINT PK_Roles PRIMARY KEY (Id)
    );
END
GO

-- ============================================================
-- TABLA: Usuarios
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Usuarios' AND xtype='U')
BEGIN
    CREATE TABLE Usuarios (
        Id             INT           NOT NULL IDENTITY(1,1),
        Correo         VARCHAR(100)  NOT NULL,
        PasswordHash   VARCHAR(255)  NOT NULL,
        RolId          INT           NOT NULL,
        FechaCreacion  DATETIME      NOT NULL DEFAULT GETDATE(),
        CONSTRAINT PK_Usuarios      PRIMARY KEY (Id),
        CONSTRAINT FK_Usuarios_Rol  FOREIGN KEY (RolId) REFERENCES Roles(Id),
        CONSTRAINT UQ_Usuarios_Correo UNIQUE (Correo)
    );
END
GO

-- ============================================================
-- TABLA: Modulos
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Modulos' AND xtype='U')
BEGIN
    CREATE TABLE Modulos (
        Id          INT           NOT NULL IDENTITY(1,1),
        Nombre      VARCHAR(100)  NOT NULL,
        Descripcion VARCHAR(255)  NULL,
        CONSTRAINT PK_Modulos PRIMARY KEY (Id)
    );
END
GO

-- ============================================================
-- TABLA: Ejercicios
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Ejercicios' AND xtype='U')
BEGIN
    CREATE TABLE Ejercicios (
        Id                INT           NOT NULL IDENTITY(1,1),
        ModuloId          INT           NOT NULL,
        Pregunta          VARCHAR(500)  NOT NULL,
        OpcionA           VARCHAR(200)  NOT NULL,
        OpcionB           VARCHAR(200)  NOT NULL,
        OpcionC           VARCHAR(200)  NOT NULL,
        OpcionD           VARCHAR(200)  NOT NULL,
        RespuestaCorrecta CHAR(1)       NOT NULL,   -- 'A', 'B', 'C' o 'D'
        Nivel             INT           NOT NULL DEFAULT 1,  -- 1=fácil, 2=medio, 3=difícil
        Tema              VARCHAR(100)  NULL,
        CONSTRAINT PK_Ejercicios        PRIMARY KEY (Id),
        CONSTRAINT FK_Ejercicios_Modulo FOREIGN KEY (ModuloId) REFERENCES Modulos(Id),
        CONSTRAINT CK_RespuestaCorrecta CHECK (RespuestaCorrecta IN ('A','B','C','D')),
        CONSTRAINT CK_Nivel             CHECK (Nivel IN (1, 2, 3))
    );
END
GO

-- ============================================================
-- TABLA: Puntajes
-- ============================================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Puntajes' AND xtype='U')
BEGIN
    CREATE TABLE Puntajes (
        Id             INT      NOT NULL IDENTITY(1,1),
        UsuarioId      INT      NOT NULL,
        ModuloId       INT      NOT NULL,
        Puntaje        INT      NOT NULL DEFAULT 0,
        FechaRegistro  DATETIME NOT NULL DEFAULT GETDATE(),
        CONSTRAINT PK_Puntajes          PRIMARY KEY (Id),
        CONSTRAINT FK_Puntajes_Usuario  FOREIGN KEY (UsuarioId) REFERENCES Usuarios(Id),
        CONSTRAINT FK_Puntajes_Modulo   FOREIGN KEY (ModuloId)  REFERENCES Modulos(Id)
    );
END
GO
