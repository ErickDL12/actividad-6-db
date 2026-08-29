-- =================================================================
-- Taller Práctico: Consultas SQL DML
-- Estudiante: Erick Daniel Londoño Jaramillo
-- Fecha: 29/08/2026
-- Gestor de Base de Datos: PostgreSQL 
-- =================================================================

-- -----------------------------------------------------------------
-- BLOQUE 1: Consultas Básicas, Filtros y Ordenamiento
-- -----------------------------------------------------------------

-- Ejercicio 1: Obtener nombre, email, ciudad y saldo de clientes activos ordenados por nombre.
SELECT nombre, email, ciudad, saldo
FROM clientes
WHERE activo = TRUE
ORDER BY nombre ASC;

-- Ejercicio 2: Listar el nombre, precio y stock de todos los productos cuyo precio esté entre $100.00 y $500.00.
SELECT nombre, precio, stock
FROM productos
WHERE precio BETWEEN 100.00 AND 500.00;

-- Ejercicio 3: Consultar todos los clientes cuyo correo electrónico termine en @mail.com y cuya ciudad sea "Bogotá" o "medellín".
SELECT *
FROM clientes
WHERE email LIKE '%@mail.com' AND ciudad IN ('Bogotá', 'Medellín');

-- Ejercicio 4: Mostrar el nombre y ciudad de los clientes que no tienen registrado un número de teléfono (IS NULL).
SELECT nombre, ciudad
FROM clientes
WHERE telefono IS NULL;

-- Ejercicio 5: Listar el nombre de cada producto, su precio original, su porcentaje de descuento y el precio final con el descuento aplicado (utiliza el alias precio_con_descuento).
SELECT nombre, precio, descuento_porcentaje, 
       precio * (1 - descuento_porcentaje / 100) AS precio_con_descuento
FROM productos;

-- Ejercicio 6: Obtener los 3 productos más caros que se encuentran actualmente disponibles (disponible = TRUE).
SELECT nombre
FROM productos
WHERE disponible = TRUE
ORDER BY precio DESC
LIMIT 3;

-- -----------------------------------------------------------------
-- BLOQUE 2: Agrupación y Funciones de Agregación
-- -----------------------------------------------------------------

-- Ejercicio 7: Calcular el total de productos en catálogo, el precio promedio, el precio mínimo, y el precio máximo de todos los productos.
SELECT COUNT(*) AS total_productos
AVG(precio) AS precio_promedio
MIN(precio) AS precio_minimo
MAX(precio) AS precio_maximo
FROM productos;

-- Ejercicio 8: Contar cuántos clientes activos hay registrados por cada ciudad
SELECT COUNT (*) AS clientes_activos
FROM clientes
WHERE activo = TRUE
GROUP BY ciudad;

-- Ejercicio 9: Calcular el total de ingresos recaudados (SUM(total)) por cada cada estado de pedido (estado)
SELECT estado,
       SUM(total) AS ingresos_recaudados
FROM pedidos
GROUP BY estado;

-- Ejercicio 10: Obtener el id de la categoría y el precio promedio de sus productos, mostrando únicamente aquellas categorías cuyo precio sea mayor a $300.00
SELECT id_categoria, AVG(precio) AS precio_promedio
FROM productos
GROUP BY id_categoria
HAVING AVG(precio) > 300.00;

-- Ejercicio 11: Mostrar la lista de clientes (id_cliente) que han realizado más de 1 un pedido, indicando cuántos pedidos tiene en total
SELECT id_cliente,
        COUNT(*) AS cantidad_pedidos
FROM pedidos
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- Ejercicio 12: Mostrar por cada categoría (id_categoria) la suma total de unidades en stock (stock), ordenando el resultado de mayor a menor stock
SELECT id_categoria, SUM(stock) AS total_stock
FROM productos
GROUP BY id_categoria
ORDER BY total_stock DESC;

-- -----------------------------------------------------------------
-- BLOQUE 3: Modificación y Actualización de Datos(UPDATE)
-- -----------------------------------------------------------------

-- Ejercicio 13: Modificar el saldo del cliente con id_cliente = 2, asignándole un nuevo saldo de $100.00
UPDATE clientes
SET saldo = 100.00
WHERE id_cliente = 2;

-- Ejercicio 14: Aumentar en un 10% el precio de todos los productos pertenecientes a la categoria 1 (Laptops)
UPDATE productos
SET precio = precio * 1.10
WHERE id_categoria = 1;

-- Ejercicio 15: Marcar como no disponibles (disponible = FALSE) todos los productos cuyo stock sea igual a 0
UPDATE productos
SET disponible = FALSE
WHERE stock = 0;

-- Ejercicio 16: Cambiar el estado a 'Entregado' a todos los pedidos que actualmente se encuentren en estado 'Enviado'
UPDATE pedidos
SET estado = 'Entregado'
WHERE estado = 'Enviado';

-- -----------------------------------------------------------------
-- BLOQUE 4: Inserciones Adicionales, Subconsultas y Eliminación (INSERT), (DELETE)
-- -----------------------------------------------------------------

-- Ejercicio 17: Insertar un nuevo cliente con tus datos (o ficticios) con saldo de $250.00, estado activo y la fecha actual
INSERT INTO clientes (nombre, email, ciudad, telefono, saldo, activo, fecha_registro)
VALUES ('Erick', 'erickdo017@gmail.com', 'Médellín', '3225649284', 250.00, TRUE, CURRENT_DATE);

-- Ejercicio 18: Consultar el nombre y precio de todos los productos cuyo precio sea superior al precio promedio de todos los productos de la tienda
SELECT nombre, precio
FROM productos
WHERE precio > (SELECT AVG(precio) FROM productos);

-- Ejercicio 19: Eliminar todos los clientes que se encuentren inactivos (activo = FALSE) y que tengan un saldo igual a %0.00
DELETE FROM clientes
WHERE activo = FALSE AND saldo = 0.00;

-- Ejercicio 20: Eliminar los pedidos cuyo estado sea 'Cancelado'
DELETE FROM detalle_pedidos
WHERE id_pedido IN (
       SELECT id_pedido
	   FROM pedidos
	   WHERE estado = 'Cancelado'
);
DELETE FROM pedidos
WHERE estado = 'Cancelado';




