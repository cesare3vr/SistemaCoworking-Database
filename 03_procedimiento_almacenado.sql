USE [SistenCoworking]
GO

/****** Objeto: StoredProcedure [dbo].[RegistrarReserva] Fecha de script: 14/12/2026 6:37:54 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE   PROCEDURE [dbo].[RegistrarReserva]
    @id_usuario INT,
    @id_sala INT,
    @fecha_inicio DATETIME2,
    @fecha_fin DATETIME2
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY

        -- 1. Validar fechas
        IF @fecha_inicio IS NULL
           OR @fecha_fin IS NULL
           OR @fecha_fin <= @fecha_inicio
        BEGIN
            ;THROW 50001, 'Fechas no validas', 1;
        END;

        BEGIN TRANSACTION;

        -- 2. Verificar usuario
        IF NOT EXISTS (
          SELECT 1
            FROM dbo.Usuarios
            WHERE id_usuario = @id_usuario
        )
        BEGIN
            ;THROW 50002, 'Usuario no existe', 1;
        END;

        -- 3. Verificar sala y bloquearla
        -- mientras se registra la reserva
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Salas WITH (UPDLOCK, HOLDLOCK)
            WHERE id_sala = @id_sala
              AND estado = 'Disponible'
        )
        BEGIN
            ;THROW 50003, 'Sala no disponible', 1;
        END;

        -- 4. Evitar horarios cruzados
        IF EXISTS (
            SELECT 1
            FROM dbo.Reservas
            WHERE id_sala = @id_sala
              AND estado = 'Activa'
              AND fecha_inicio < @fecha_fin
              AND fecha_fin > @fecha_inicio
        )
        BEGIN
            ;THROW 50004, 'Horario ocupado', 1;
        END;

        -- 5. Registrar reserva
        INSERT INTO dbo.Reservas
        (id_usuario, id_sala, fecha_inicio, fecha_fin)
        VALUES
        (@id_usuario, @id_sala, @fecha_inicio, @fecha_fin);

        COMMIT TRANSACTION;

        SELECT CAST(SCOPE_IDENTITY() AS INT)
            AS id_reserva;

    END TRY

    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO


