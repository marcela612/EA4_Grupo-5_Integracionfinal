DROP DATABASE IF EXISTS jardineria;
CREATE DATABASE jardineria;
USE jardineria;

-- Tabla oficina
CREATE TABLE oficina (
  ID_oficina INT AUTO_INCREMENT PRIMARY KEY,
  Descripcion VARCHAR(50) NOT NULL,
  ciudad VARCHAR(30) NOT NULL,
  pais VARCHAR(50) NOT NULL,
  region VARCHAR(50),
  codigo_postal VARCHAR(10) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  linea_direccion1 VARCHAR(50) NOT NULL
);

-- Tabla cliente
CREATE TABLE cliente (
  ID_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nombre_cliente VARCHAR(50) NOT NULL,
  ciudad VARCHAR(50) NOT NULL,
  pais VARCHAR(50) NOT NULL,
  limite_credito DECIMAL(15,2),
  ID_empleado_rep_ventas INT
);

-- Tabla empleado
CREATE TABLE empleado (
  ID_empleado INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50),
  apellido1 VARCHAR(50),
  puesto VARCHAR(50)
);

-- Tabla producto
CREATE TABLE producto (
  ID_producto INT AUTO_INCREMENT PRIMARY KEY,
  CodigoProducto VARCHAR(15),
  nombre VARCHAR(70),
  Categoria INT,
  precio_venta DECIMAL(15,2)
);

-- Tabla pedido
CREATE TABLE pedido (
  ID_pedido INT AUTO_INCREMENT PRIMARY KEY,
  ID_cliente INT,
  fecha_pedido DATE,
  FOREIGN KEY (ID_cliente) REFERENCES cliente(ID_cliente)
);

-- Tabla detalle_pedido
CREATE TABLE detalle_pedido (
  ID_detalle_pedido INT AUTO_INCREMENT PRIMARY KEY,
  ID_pedido INT,
  ID_producto INT,
  cantidad INT,
  precio_unidad DECIMAL(15,2),
  FOREIGN KEY (ID_pedido) REFERENCES pedido(ID_pedido),
  FOREIGN KEY (ID_producto) REFERENCES producto(ID_producto)
);

-- ======================
-- INSERTS DE EJEMPLO
-- ======================
INSERT INTO oficina (Descripcion, ciudad, pais, region, codigo_postal, telefono, linea_direccion1)
VALUES 
('Oficina Central', 'Barcelona', 'España', 'Cataluña', '08019', '+34 933 930 000', 'Diagonal 123'),
('Sucursal Norte', 'Madrid', 'España', 'Madrid', '28001', '+34 911 230 450', 'Calle Mayor 45'),
('Sucursal Sur', 'Sevilla', 'España', 'Andalucía', '41001', '+34 955 123 789', 'Av. Constitución 14');

INSERT INTO empleado (nombre, apellido1, puesto)
VALUES 
('Juan', 'Pérez', 'Representante Ventas'),
('María', 'Gómez', 'Gerente'),
('Carlos', 'López', 'Representante Ventas');

INSERT INTO cliente (nombre_cliente, ciudad, pais, limite_credito, ID_empleado_rep_ventas)
VALUES
('Cliente Uno', 'Barcelona', 'España', 5000, 1),
('Cliente Dos', 'Madrid', 'España', 8000, 3),
('Cliente Tres', 'Sevilla', 'España', 6000, 1);

INSERT INTO producto (CodigoProducto, nombre, Categoria, precio_venta)
VALUES
('P001', 'Rosa Roja', 1, 10.50),
('P002', 'Tulipán Amarillo', 1, 7.80),
('P003', 'Orquídea Blanca', 2, 25.00);

INSERT INTO pedido (ID_cliente, fecha_pedido)
VALUES
(1, '2025-09-01'),
(2, '2025-09-02'),
(3, '2025-09-03');

INSERT INTO detalle_pedido (ID_pedido, ID_producto, cantidad, precio_unidad)
VALUES
(1, 1, 10, 10.50),
(1, 2, 5, 7.80),
(2, 3, 3, 25.00),
(3, 1, 7, 10.50);
