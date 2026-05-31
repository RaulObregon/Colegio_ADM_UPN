CREATE TABLE Cursos (
    Id            INT IDENTITY(1,1) PRIMARY KEY,
    Nombre        VARCHAR(100) NOT NULL,
    Descripcion   VARCHAR(255),
    Activo        BIT NOT NULL DEFAULT 1,
    FechaCreacion DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Clases (
    Id            INT IDENTITY(1,1) PRIMARY KEY,

    CursoId       INT NOT NULL,
    ProfesorId    INT NOT NULL,

    Grado         INT NOT NULL,
    Seccion       CHAR(1) NOT NULL,

    Nombre        VARCHAR(100),

    Activo        BIT NOT NULL DEFAULT 1,

    FechaCreacion DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Clases_Curso
        FOREIGN KEY (CursoId)
        REFERENCES Cursos(Id),

    CONSTRAINT FK_Clases_Profesor
        FOREIGN KEY (ProfesorId)
        REFERENCES Usuarios(Id)
);


CREATE TABLE ClaseAlumnos (

    Id INT IDENTITY(1,1) PRIMARY KEY,

    ClaseId INT NOT NULL,
    AlumnoId INT NOT NULL,

    FechaAsignacion DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_ClaseAlumno_Clase
        FOREIGN KEY (ClaseId)
        REFERENCES Clases(Id),

    CONSTRAINT FK_ClaseAlumno_Alumno
        FOREIGN KEY (AlumnoId)
        REFERENCES Usuarios(Id)
);
