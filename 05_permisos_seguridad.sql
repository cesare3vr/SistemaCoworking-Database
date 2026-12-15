USE master;
GO

-- En una instalacion nueva, crear el login.
-- CREATE LOGIN coworking_app


USE SistenCoworking;
GO

-- Verifica que exista el login
IF SUSER_ID('coworking_app') IS NULL
BEGIN
;THROW 50010, 'Primero debe crear el login coworking_app', 1;END;

-- Crear usuario de base de datos
IF DATABASE_PRINCIPAL_ID('coworking_app') IS NULL
BEGIN
    CREATE USER coworking_app
    FOR LOGIN coworking_app;
END;

GRANT SELECT ON dbo.Usuarios TO coworking_app;
GRANT SELECT ON dbo.Salas TO coworking_app;
GRANT SELECT ON dbo.Reservas TO coworking_app;

GRANT EXECUTE ON dbo.RegistrarReserva TO coworking_app;
GO