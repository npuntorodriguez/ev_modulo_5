-- Insertar datos
INSERT INTO productos (nombre, descripcion, precio, cantidad_inventario)
VALUES ('Laptop', 'Laptop básica', 550.00, 10),
('Impresora', 'Impresora multifuncional', 250.00, 5);

INSERT INTO proveedores (nombre, direccion, telefono, email)
VALUES ('TechSupply', 'Calle 1', '555-1234', 'contacto@tech.com');

INSERT INTO transacciones (tipo, fecha, cantidad, id_producto, id_proveedor)
VALUES ('compra', '2025-01-10', 5, 1, 1);

-- Actualizar inventario
UPDATE productos
SET cantidad_inventario = cantidad_inventario - 2
WHERE id_producto = 1;



--- Desde aquí en adelante son eliminaciones de datos ---
-- Eliminar un producto - se puede porque no tiene transacciones asociadas
DELETE FROM productos
WHERE id_producto = 2;

-- Eliminar un proveedor - no se puede porque tiene transacciones asociadas
DELETE FROM proveedores
WHERE id_proveedor = 1;

-- Eliminar un proveedor aun con transacciones asociadas
SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM proveedores
WHERE id_proveedor = 1;
SET FOREIGN_KEY_CHECKS = 1;