USE SistenCoworking;
GO

-- Indice para consultar disponibilidad de salas
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Reservas_Sala_Horario'
    AND object_id = OBJECT_ID('dbo.Reservas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Reservas_Sala_Horario
    ON dbo.Reservas (
        id_sala ASC,
        estado ASC,
        fecha_inicio ASC
    )
    INCLUDE (fecha_fin);
END;
GO

-- Indice para consultar reservas por usuario
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Reservas_Usuario'
    AND object_id = OBJECT_ID('dbo.Reservas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Reservas_Usuario
    ON dbo.Reservas (id_usuario ASC);
END;
GO