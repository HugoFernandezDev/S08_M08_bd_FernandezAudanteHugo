IF DB_ID('ZetaGameDB') IS NULL
BEGIN
    CREATE DATABASE ZetaGameDB;
END
GO

USE ZetaGameDB;
GO

IF OBJECT_ID('dbo.juegos', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.juegos;
END
GO

CREATE TABLE dbo.juegos (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(120) NOT NULL,
    descripcion NVARCHAR(500) NOT NULL,
    genero NVARCHAR(80) NOT NULL,
    plataforma NVARCHAR(80) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    fecha_lanzamiento DATE NULL,
    eliminado BIT NOT NULL CONSTRAINT DF_juegos_eliminado DEFAULT(0),
    fecha_creacion DATETIME2 NOT NULL CONSTRAINT DF_juegos_fecha_creacion DEFAULT(SYSDATETIME()),
    fecha_actualizacion DATETIME2 NULL,
    fecha_eliminacion DATETIME2 NULL
);
GO

CREATE INDEX IX_juegos_eliminado_id
ON dbo.juegos (eliminado, id DESC);
GO

INSERT INTO dbo.juegos (nombre, descripcion, genero, plataforma, precio, fecha_lanzamiento, eliminado, fecha_actualizacion)
VALUES
('Elden Ring', 'RPG de mundo abierto con combate desafiante.', 'RPG', 'PC', 189.90, '2022-02-25', 0, SYSDATETIME()),
('Forza Horizon 5', 'Juego de carreras en mundo abierto en Mexico.', 'Carreras', 'Xbox', 149.90, '2021-11-09', 0, SYSDATETIME()),
('Hollow Knight', 'Metroidvania de accion y exploracion.', 'Accion', 'PC', 49.90, '2017-02-24', 0, SYSDATETIME());
GO
