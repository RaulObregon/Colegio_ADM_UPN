
ALTER TABLE Ejercicios
ADD ClaseId INT NULL;

ALTER TABLE Ejercicios
ADD CONSTRAINT FK_Ejercicios_Clase
FOREIGN KEY (ClaseId)
REFERENCES Clases(Id);

CREATE TABLE RespuestasAlumno (

    Id INT IDENTITY(1,1) PRIMARY KEY,

    EjercicioId INT NOT NULL,
    AlumnoId INT NOT NULL,

    Respuesta VARCHAR(10),

    Correcto BIT,

    Puntaje INT,

    FechaRespuesta DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Respuesta_Ejercicio
        FOREIGN KEY (EjercicioId)
        REFERENCES Ejercicios(Id),

    CONSTRAINT FK_Respuesta_Alumno
        FOREIGN KEY (AlumnoId)
        REFERENCES Usuarios(Id)
);
CREATE TABLE Notas (

    Id INT IDENTITY(1,1) PRIMARY KEY,

    ClaseId INT,
    AlumnoId INT,

    NotaFinal DECIMAL(5,2),

    Observacion VARCHAR(255),

    FechaRegistro DATETIME DEFAULT GETDATE()
);

ALTER TABLE Ejercicios
ADD ClaseId INT NULL;

ALTER TABLE Ejercicios
ADD CONSTRAINT FK_Ejercicios_Clase
FOREIGN KEY (ClaseId)
REFERENCES Clases(Id);

