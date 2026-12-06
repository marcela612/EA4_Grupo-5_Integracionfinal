-- =====================================================
-- 01) Crear base de datos del Data Mart
-- =====================================================
DROP DATABASE IF EXISTS jardineria_datamart;
CREATE DATABASE jardineria_datamart;
USE jardineria_datamart;

-- =====================================================
-- 02) Tablas Dimensión
-- =====================================================

-- Dimensión Producto
CREATE TABLE dim_producto (
  ID_producto INT PRIMARY KEY,
  CodigoProducto VARCHAR(15),
  nombre VARCHAR(70),
  Categoria INT,
  precio_venta DECIMAL(15,2)
);

-- Dimensión Cliente (sin ID_empleado_rep_ventas)
CREATE TABLE dim_cliente (
  ID_cliente INT PRIMARY KEY,
  nombre_cliente VARCHAR(50),
  ciudad VARCHAR(50),
  pais VARCHAR(50),
  limite_credito DECIMAL(15,2)
);

-- Dimensión Empleado
CREATE TABLE dim_empleado (
  ID_empleado INT PRIMARY KEY,
  nombre VARCHAR(50),
  apellido1 VARCHAR(50),
  puesto VARCHAR(50)
);

-- Dimensión Tiempo
CREATE TABLE dim_tiempo (
  id_tiempo INT AUTO_INCREMENT PRIMARY KEY,
  fecha DATE,
  anio INT,
  mes INT,
  dia INT,
  trimestre INT,
  UNIQUE KEY uq_fecha (fecha)
);

-- =====================================================
-- 03) Tabla de Hechos
-- =====================================================
CREATE TABLE fact_ventas (
  id_fact INT AUTO_INCREMENT PRIMARY KEY,
  id_tiempo INT,
  id_cliente INT,
  id_producto INT,
  id_empleado INT,
  cantidad INT,
  total DECIMAL(15,2),
  FOREIGN KEY (id_tiempo) REFERENCES dim_tiempo(id_tiempo),
  FOREIGN KEY (id_cliente) REFERENCES dim_cliente(ID_cliente),
  FOREIGN KEY (id_producto) REFERENCES dim_producto(ID_producto),
  FOREIGN KEY (id_empleado) REFERENCES dim_empleado(ID_empleado)
);

-- =====================================================
-- 04) Poblar Dimensiones desde STAGING
-- =====================================================

-- Dim Producto
INSERT INTO dim_producto (ID_producto, CodigoProducto, nombre, Categoria, precio_venta)
SELECT DISTINCT ID_producto, CodigoProducto, nombre, Categoria, precio_venta
FROM staging_jardineria.stg_producto;

-- Dim Cliente (aquí corregimos el problema: solo 5 columnas)
INSERT INTO dim_cliente (ID_cliente, nombre_cliente, ciudad, pais, limite_credito)
SELECT ID_cliente, nombre_cliente, ciudad, pais, limite_credito
FROM staging_jardineria.stg_cliente;

-- Dim Empleado
INSERT INTO dim_empleado (ID_empleado, nombre, apellido1, puesto)
SELECT DISTINCT ID_empleado, nombre, apellido1, puesto
FROM staging_jardineria.stg_empleado;

-- Dim Tiempo
INSERT INTO dim_tiempo (fecha, anio, mes, dia, trimestre)
SELECT DISTINCT fecha_pedido, YEAR(fecha_pedido), MONTH(fecha_pedido), DAY(fecha_pedido), QUARTER(fecha_pedido)
FROM staging_jardineria.stg_pedido
WHERE fecha_pedido IS NOT NULL
ON DUPLICATE KEY UPDATE fecha = fecha;

-- =====================================================
-- 05) Poblar Fact Ventas
-- =====================================================
INSERT INTO fact_ventas (id_tiempo, id_cliente, id_producto, id_empleado, cantidad, total)
SELECT
  t.id_tiempo,
  p.ID_cliente,
  dp.ID_producto,
  c.ID_empleado_rep_ventas,
  SUM(dp.cantidad) AS cantidad_total,
  SUM(dp.cantidad * dp.precio_unidad) AS total_ventas
FROM staging_jardineria.stg_detalle_pedido dp
JOIN staging_jardineria.stg_pedido p ON dp.ID_pedido = p.ID_pedido
LEFT JOIN staging_jardineria.stg_cliente c ON p.ID_cliente = c.ID_cliente
JOIN dim_tiempo t ON t.fecha = p.fecha_pedido
GROUP BY t.id_tiempo, p.ID_cliente, dp.ID_producto, c.ID_empleado_rep_ventas;
