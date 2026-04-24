# Base de Datos - ZetaGameDB (SQL Server)

Resumen

Script y guía para crear la base de datos `ZetaGameDB` y la tabla `juegos` que utiliza el backend. Incluye datos de ejemplo, índice de rendimiento y recomendaciones de seguridad y operaciones básicas (backup/restore).

Archivo principal

- `database-sqlserver-juegos.sql` (ubicado en la raíz del repo)
  - Crea la base `ZetaGameDB` si no existe
  - Crea tabla `dbo.juegos` con columnas: id, nombre, descripcion, genero, plataforma, precio, fecha_lanzamiento, eliminado (BIT), fecha_creacion, fecha_actualizacion, fecha_eliminacion
  - Inserta filas de ejemplo
  - Crea índice `IX_juegos_eliminado_id` en (eliminado, id DESC)

Ejecutar el script

Opciones simples:

- Usando sqlcmd (Windows / Contenedor):

```
sqlcmd -S localhost -U sa -P "YourStrong!Passw0rd" -i database-sqlserver-juegos.sql
```

- Usando SQL Server Management Studio (SSMS): abrir archivo y ejecutar.

Docker (comando recomendado para desarrollo)

```
docker run -e "ACCEPT_EULA=Y" -e "SA_PASSWORD=YourStrong!Passw0rd" -p 1433:1433 --name sqlserver-zeta -d mcr.microsoft.com/mssql/server:2022-latest
```

Notas operativas y rendimiento

- Índice: `IX_juegos_eliminado_id` optimiza consultas que filtran por `eliminado` y ordenan por `id`.
- Estadísticas: ejecutar `UPDATE STATISTICS dbo.juegos` periódicamente si hay muchos cambios masivos.
- Locking/Batching: para inserciones masivas, usar batching o `TABLOCK` según el caso.

Borrado lógico

- La columna `eliminado` (BIT) indica registros visibles (`0`) o no (`1`).
- `fecha_eliminacion` almacena cuándo se marcó como eliminado.
- Restauración: `UPDATE dbo.juegos SET eliminado = 0, fecha_eliminacion = NULL WHERE id = @id`.

Backup y seguridad

- Cambiar la contraseña `SA` por una fuerte y no usarla en producción.
- Habilitar cuentas con acceso mínimo (crear usuario y dar permisos solo a la base ZetaGameDB).
- Backup programado con `BACKUP DATABASE ZetaGameDB TO DISK = '...\ZetaGameDB.bak'`.

Consultas útiles

- Listar juegos activos (limitar con TOP):

```sql
SELECT TOP (100) * FROM dbo.juegos WHERE eliminado = 0 ORDER BY id DESC;
```

- Restaurar un juego eliminado:

```sql
UPDATE dbo.juegos SET eliminado = 0, fecha_eliminacion = NULL, fecha_actualizacion = SYSDATETIME() WHERE id = 3;
```

- Marcar como eliminado (lógico):

```sql
UPDATE dbo.juegos SET eliminado = 1, fecha_eliminacion = SYSDATETIME(), fecha_actualizacion = SYSDATETIME() WHERE id = 2;
```

Soporte

Para incidencias en rendimiento: revisar índices, bloqueo de consultas largas (`sp_whoisactive` si disponible), y la configuración del pool de conexiones del backend (Hikari).

Seguridad

- No dejar `SA` con contraseña por defecto en entornos públicos.
- Usar TLS y firewall para restringir acceso del puerto 1433.
