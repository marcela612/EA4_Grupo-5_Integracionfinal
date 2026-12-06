USE jardineria;

-- ===================================================
-- VALIDACIONES
-- ===================================================
SELECT COUNT(*) AS total_oficinas FROM oficina;
SELECT COUNT(*) AS total_empleados FROM empleado;
SELECT COUNT(*) AS total_clientes FROM cliente;
SELECT COUNT(*) AS total_pedidos FROM pedido;
SELECT COUNT(*) AS total_productos FROM producto;
SELECT COUNT(*) AS total_detalles FROM detalle_pedido;
SELECT COUNT(*) AS total_pagos FROM pago;