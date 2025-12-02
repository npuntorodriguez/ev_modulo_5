-- Todos los productos del inventario
SELECT * FROM productos;

-- Proveedores de un producto específico
SELECT proveedores.*
FROM proveedores
JOIN transacciones ON proveedores.id_proveedor = transacciones.id_proveedor
WHERE transacciones.id_producto = 1;

-- Transacciones en una fecha
SELECT * FROM transacciones
WHERE fecha = '2025-01-15';

-- Total de productos vendidos
SELECT SUM(cantidad) AS total_vendido
FROM transacciones
WHERE tipo = 'venta';

-- Valor total de compras
SELECT SUM(cantidad * precio) AS total_compras
FROM transacciones
JOIN productos USING(id_producto)
WHERE tipo = 'compra';
