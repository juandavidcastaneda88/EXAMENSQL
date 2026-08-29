
/*1. Productos y categorías
Mostrar el nombre del producto, precio y nombre de la categoría a la que pertenece.*/
SELECT
    p.nombre AS producto,
    p.precio,
    c.nombre AS categoria
FROM producto AS p
INNER JOIN categoria AS c
    ON p.id_categoria = c.id_categoria;
    
    
/*2. Ventas realizadas
Mostrar cada venta indicando:
● Identificador de la venta.
● Fecha.
● Nombre completo del cliente.
● Nombre completo del empleado.*/
SELECT
    v.id_venta,
    v.fecha,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    CONCAT(e.nombre, ' ', e.apellido) AS empleado
FROM venta AS v
INNER JOIN cliente AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN empleado AS e
    ON v.id_empleado = e.id_empleado
ORDER BY v.id_venta;


/*3. Productos por categoría
Mostrar cada categoría junto con la cantidad de productos que posee.
Ordenar de mayor a menor cantidad.
Debe utilizar:
● COUNT()
● GROUP BY
● ORDER BY*/

SELECT
    c.nombre AS categoria,
    COUNT(p.id_producto) AS cantidad_productos
FROM categoria AS c
LEFT JOIN producto AS p
    ON c.id_categoria = p.id_categoria
GROUP BY
    c.id_categoria,
    c.nombre
ORDER BY cantidad_productos DESC;

/*4. Facturación por empleado
Determinar cuánto dinero ha generado cada empleado mediante las ventas que ha
registrado.
Mostrar:
● Nombre del empleado.
● Cantidad de ventas.
● Total vendido.
Mostrar únicamente empleados que hayan generado más de $2.000.000.
Debe utilizar:
● COUNT()
● SUM()
● GROUP BY
● HAVING 
*/

SELECT
    CONCAT(e.nombre, ' ', e.apellido) AS empleado,
    COUNT(DISTINCT v.id_venta) AS cantidad_ventas,
    SUM(dv.subtotal) AS total_vendido
FROM empleado AS e
INNER JOIN venta AS v
    ON e.id_empleado = v.id_empleado
INNER JOIN detalle_venta AS dv
    ON v.id_venta = dv.id_venta
GROUP BY
    e.id_empleado,
    e.nombre,
    e.apellido
HAVING SUM(dv.subtotal) > 2000000
ORDER BY total_vendido DESC;

/*5. Productos por encima del promedio
Mostrar los productos cuyo precio sea superior al precio promedio de todos los
productos.
Mostrar:
● Producto.
● Precio.*/

SELECT
    p.nombre AS producto,
    p.precio
FROM producto AS p
WHERE p.precio > (
    SELECT AVG(precio)
    FROM producto
)
ORDER BY p.precio DESC;
