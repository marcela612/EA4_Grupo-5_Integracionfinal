# Data mart de ventas: Jardinería

Proyecto de Bases de Datos II. Toma la base transaccional de una empresa de jardinería, la pasa por un área de staging y la carga en un modelo en estrella para analizar las ventas por cliente, producto, empleado y mes.

**Tecnologías:** MySQL 8, SQL, modelado dimensional.

## Modelo en estrella

![Modelo en estrella con la tabla fact_ventas y cuatro dimensiones](01_Documentacion/Diagrama_Modelo_Estrella.png)

| Tabla | Contenido |
| --- | --- |
| `fact_ventas` | Cantidad y total vendido por fecha, cliente, producto y empleado |
| `dim_cliente` | Nombre, ciudad, país y límite de crédito |
| `dim_producto` | Código, nombre, categoría y precio de venta |
| `dim_empleado` | Nombre, apellido y puesto |
| `dim_tiempo` | Fecha, año, mes, día y trimestre |

## Proceso ETL

Los scripts están en `05_Proceso_ETL` y se ejecutan en orden:

| Script | Qué hace |
| --- | --- |
| `01_origen.sql` | Crea la base transaccional `jardineria` con datos de muestra |
| `02_staging.sql` | Copia las tablas a `staging_jardineria` |
| `03_transformacion.sql` | Asegura precios positivos y reemplaza créditos nulos por 0 |
| `04_datamart.sql` | Crea `jardineria_datamart`, sus dimensiones y la tabla de hechos, y las carga |
| `05_consultas.sql` | Consulta las ventas por cliente, producto, empleado y mes |

> **Atención:** los scripts `01`, `02` y `04` borran y vuelven a crear sus bases de datos. Ejecútalos en un servidor de pruebas.

En MySQL Workbench, abre y ejecuta cada archivo en ese orden. Desde la consola de `mysql`, ubicada en la raíz del repositorio:

```sql
SOURCE 05_Proceso_ETL/01_origen.sql;
SOURCE 05_Proceso_ETL/02_staging.sql;
SOURCE 05_Proceso_ETL/03_transformacion.sql;
SOURCE 05_Proceso_ETL/04_datamart.sql;
SOURCE 05_Proceso_ETL/05_consultas.sql;
```

## Resultado con los datos de muestra

| Producto | Unidades vendidas | Total de ventas |
| --- | ---: | ---: |
| Rosa Roja | 17 | 178.50 |
| Orquídea Blanca | 3 | 75.00 |
| Tulipán Amarillo | 5 | 39.00 |

El total de `fact_ventas` (292.50) coincide con el de `detalle_pedido` en la base de origen.

## Estructura del repositorio

| Carpeta | Contenido |
| --- | --- |
| `01_Documentacion` | Diagrama e informes de cada entrega |
| `02_Consultas_SQL` | Versión inicial de la base, procedimientos almacenados, función `TotalVentasCliente` y trigger de inventario |
| `03_Backup_SQL` | Respaldos de las bases |
| `04_Prueba_Calidad_Datos` | Conteos para validar la carga |
| `05_Proceso_ETL` | Proceso ETL completo |

El repositorio conserva dos versiones de la base, porque el proyecto avanzó por entregas:

- **Versión inicial:** incluye más campos, como inventario y pagos. Corresponde a `02_Consultas_SQL`, `04_Prueba_Calidad_Datos`, `jardineria_backups.sql`, `staging_jardineria_backups.sql` y `comparacion_staging.sql`.
- **Versión final:** es la que alimenta el data mart. Corresponde a `05_Proceso_ETL`, `backup_jardineria.sql`, `backup_staging_jardineria.sql` y `backup_jardineria_datamart.sql`.

Los procedimientos, la función y el trigger de `02_Consultas_SQL/05_consultas.sql` necesitan la versión inicial. Las consultas analíticas del final de ese archivo necesitan el data mart.

## Equipo

- Yuri Marcela Cuervo Quintero, [@marcela612](https://github.com/marcela612)
- John Neider Cuervo Quintero
