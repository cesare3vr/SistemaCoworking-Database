# Sistema Coworking - Base de Datos

## Descripción del proyecto

Base de datos relacional desarrollada en Microsoft SQL Server para gestionar usuarios, salas y reservas de un sistema Coworking.

## Tecnologías utilizadas

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Transact-SQL (T-SQL)
- TypeORM
- NestJS
- GitHub



| Archivo | Función |
|---|---|
| 01_creacion_tablas.sql | Creación de tablas y restricciones. |
| 02_creacion_indices.sql | Creación de índices. |
| 03_procedimiento_almacenado.sql | Registro y validación de reservas. |
| 04_carga_inicial.sql | Inserción de datos de ejemplo. |
| 05_permisos_seguridad.sql | Configuración de permisos. |

## Instrucciones de instalación

1. Abrir SQL Server Management Studio.
2. Crear una base de datos llamada SistenCoworking.
3. Ejecutar los scripts SQL del 01 al 04 en orden.
4. Crear el login coworking_app con una contraseña segura.
5. Ejecutar el script 05 para configurar los permisos.
6. Configurar las variables de entorno del backend.
7. Iniciar el servidor NestJS.

Los scripts fueron preparados a partir de la base de datos utilizada durante el desarrollo. No se realizó una prueba completa de reinstalación desde cero.

## Repositorio del backend

https://github.com/cesare3vr/SistemaCoworking-Backend
