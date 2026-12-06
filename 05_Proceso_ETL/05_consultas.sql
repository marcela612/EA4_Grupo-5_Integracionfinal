USE jardineria_datamart;

-- Total de ventas por cliente
SELECT c.nombre_cliente, SUM(f.total) AS total_cliente
FROM fact_ventas f
JOIN dim_cliente c ON f.id_cliente = c.ID_cliente
GROUP BY c.nombre_cliente;

-- Total de ventas por producto
SELECT p.nombre, SUM(f.cantidad) AS unidades_vendidas, SUM(f.total) AS total_ventas
FROM fact_ventas f
JOIN dim_producto p ON f.id_producto = p.ID_producto
GROUP BY p.nombre;

-- Total de ventas por empleado
SELECT e.nombre, e.apellido1, SUM(f.total) AS total_vendido
FROM fact_ventas f
JOIN dim_empleado e ON f.id_empleado = e.ID_empleado
GROUP BY e.nombre, e.apellido1;

-- Ventas por mes
SELECT t.anio, t.mes, SUM(f.total) AS ventas_mes
FROM fact_ventas f
JOIN dim_tiempo t ON f.id_tiempo = t.id_tiempo
GROUP BY t.anio, t.mes
ORDER BY t.anio, t.mes;
