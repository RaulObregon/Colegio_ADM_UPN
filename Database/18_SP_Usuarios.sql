
ALTER PROCEDURE sp_Usuarios_Listar
AS
BEGIN

    SELECT
        u.Id,
        p.Nombre,
        p.Apellido,
        u.Correo,
        r.Nombre AS Rol,
		u.Activo
    FROM Usuarios u
    INNER JOIN Roles r
        ON r.Id = u.RolId
    LEFT JOIN Perfiles p
        ON p.UsuarioId = u.Id

END

CREATE PROCEDURE sp_Usuarios_Crear

    @Nombre VARCHAR(100),
    @Apellido VARCHAR(100),
    @Correo VARCHAR(100),
    @PasswordHash VARCHAR(255),
    @RolId INT

AS
BEGIN

    INSERT INTO Usuarios
    (
        Correo,
        PasswordHash,
        RolId
    )
    VALUES
    (
        @Correo,
        @PasswordHash,
        @RolId
    )

    DECLARE @UsuarioId INT = SCOPE_IDENTITY()

    INSERT INTO Perfiles
    (
        UsuarioId,
        Nombre,
        Apellido
    )
    VALUES
    (
        @UsuarioId,
        @Nombre,
        @Apellido
    )

END

CREATE OR ALTER PROCEDURE sp_Usuarios_Obtener
    @Id INT
AS
BEGIN

    SET NOCOUNT ON;

    SELECT
        u.Id,
        p.Nombre,
        p.Apellido,
        u.Correo,
        u.RolId,
        u.Activo

    FROM Usuarios u

    LEFT JOIN Perfiles p
        ON p.UsuarioId = u.Id

    WHERE u.Id = @Id

END

CREATE OR ALTER PROCEDURE sp_Usuarios_Crear

    @Nombre VARCHAR(100),
    @Apellido VARCHAR(100),
    @Correo VARCHAR(100),
    @PasswordHash VARCHAR(255),
    @RolId INT

AS
BEGIN

    SET NOCOUNT ON;

    INSERT INTO Usuarios
    (
        Correo,
        PasswordHash,
        RolId
    )
    VALUES
    (
        @Correo,
        @PasswordHash,
        @RolId
    )

    DECLARE @UsuarioId INT = SCOPE_IDENTITY()

    INSERT INTO Perfiles
    (
        UsuarioId,
        Nombre,
        Apellido
    )
    VALUES
    (
        @UsuarioId,
        @Nombre,
        @Apellido
    )

END


CREATE OR ALTER PROCEDURE sp_Usuarios_Actualizar

    @Id INT,
    @Nombre VARCHAR(100),
    @Apellido VARCHAR(100),
    @Correo VARCHAR(100),
    @RolId INT,
    @Activo BIT

AS
BEGIN

    SET NOCOUNT ON;

    UPDATE Usuarios
    SET
        Correo = @Correo,
        RolId = @RolId,
        Activo = @Activo
    WHERE Id = @Id

    UPDATE Perfiles
    SET
        Nombre = @Nombre,
        Apellido = @Apellido
    WHERE UsuarioId = @Id

END


CREATE OR ALTER PROCEDURE sp_Usuarios_Eliminar
    @Id INT
AS
BEGIN

    SET NOCOUNT ON;

    UPDATE Usuarios
    SET Activo = 0
    WHERE Id = @Id

END