CREATE TABLE Asistencia (

    Id INT IDENTITY(1,1) PRIMARY KEY,

    ClaseId INT,
    AlumnoId INT,

    Fecha DATE,

    Presente BIT
);