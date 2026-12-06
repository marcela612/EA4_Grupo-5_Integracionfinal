USE staging_jardineria;

-- Ejemplo de limpieza: asegurar precios positivos
UPDATE stg_detalle_pedido SET precio_unidad = ABS(precio_unidad);

-- Ejemplo: limitar créditos nulos a 0
UPDATE stg_cliente SET limite_credito = IFNULL(limite_credito,0);
