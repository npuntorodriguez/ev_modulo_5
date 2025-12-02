# Evaluación del Módulo – Sistema de Gestión de Inventario 
Se documenta los requisitos 1 - 7 - 8 - y 9 en este README
1. Modelo Relacional (ER y traducción a tablas)
Entidades

productos
id_producto (PK)

nombre

descripcion

precio

cantidad_inventario

Proveedores

id_proveedor (PK)

nombre

direccion

telefono

email

Transacciones

id_transaccion (PK)

tipo (compra/venta)

fecha

cantidad

id_producto (FK → productos.id_producto)

id_proveedor (FK → proveedores.id_proveedor)

Relaciones

Un proveedor puede realizar muchas transacciones.

Un producto puede aparecer en muchas transacciones.

La tabla transacciones conecta productos y proveedores.
_______________________________________________
7. Normalización 

Las tablas están en 1NF porque no hay datos repetidos ni valores múltiples.

Están en 2NF porque cada tabla depende por completo de su clave primaria.

Están en 3NF porque no hay dependencias entre columnas no clave.

Esto evita duplicación de datos y mantiene integridad.

8. Manejo de Restricciones

CHECK (precio > 0)

CHECK (cantidad_inventario >= 0)

Llaves primarias y foráneas para garantizar integridad referencial.

Tipos de datos adecuados para cada columna.

9. Documentación Final

El modelo se basa en tres entidades principales: productos, proveedores y transacciones.

Se aplicó integridad referencial mediante claves foráneas.

Se incluyeron restricciones para evitar valores inválidos.

Se agregaron consultas básicas, complejas y transacciones SQL para manejo del inventario