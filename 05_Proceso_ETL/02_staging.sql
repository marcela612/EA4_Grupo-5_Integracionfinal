DROP DATABASE IF EXISTS staging_jardineria;
CREATE DATABASE staging_jardineria;
USE staging_jardineria;

CREATE TABLE stg_cliente AS SELECT * FROM jardineria.cliente;
CREATE TABLE stg_empleado AS SELECT * FROM jardineria.empleado;
CREATE TABLE stg_producto AS SELECT * FROM jardineria.producto;
CREATE TABLE stg_pedido AS SELECT * FROM jardineria.pedido;
CREATE TABLE stg_detalle_pedido AS SELECT * FROM jardineria.detalle_pedido;
