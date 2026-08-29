# Examen SQL — Sistema de Ventas

PROYECTO CONSTRUIDO EN MYSQL Workbench

<img width="1134" height="742" alt="image" src="https://github.com/user-attachments/assets/5eff51ce-9e2f-4153-a1c8-cf587c3ebdc3" />


## Situación problema

Una pequeña tienda de tecnología necesita un sistema para registrar sus productos y las
ventas realizadas a sus clientes.
La tienda maneja diferentes categorías de productos. Cada producto pertenece a una
única categoría.
Los clientes pueden realizar varias compras y cada compra es registrada por un empleado
de la tienda.
Una venta puede contener uno o varios productos. Para cada producto vendido se debe
registrar la cantidad adquirida y el subtotal correspondiente.
La empresa necesita consultar información sobre sus productos, clientes, empleados y
ventas para tomar decisiones comerciales.
Construcción de la base de datos
A partir del enunciado, determine las entidades necesarias y cree las tablas
correspondientes.
La base de datos debe contener como mínimo:
● 6 tablas
● Claves primarias.
● Claves foráneas.
● Relaciones correctamente definidas.
● Tipos de datos apropiados.
● Restricciones NOT NULL donde sean necesarias.


Datos mínimos
Los estudiantes deben ingresar datos propios:

<img width="407" height="332" alt="image" src="https://github.com/user-attachments/assets/e6a8125d-a125-4ec8-b065-029b97126e48" />

Consultas SQL
Una vez creada y poblada la base de datos, resolver las siguientes consultas.
## 1. Productos y categorías

Mostrar el nombre del producto, precio y nombre de la categoría a la que pertenece.

<img width="367" height="104" alt="image" src="https://github.com/user-attachments/assets/ef73ec26-4ae1-4b7c-9880-36881b36dcc9" />


## 2. Ventas realizadas

Mostrar cada venta indicando:
● Identificador de la venta.
● Fecha.
● Nombre completo del cliente.
● Nombre completo del empleado.

<img width="446" height="107" alt="image" src="https://github.com/user-attachments/assets/a7c4c655-0177-4f50-a6e2-b5705762c89c" />


## 3. Productos por categoría


Mostrar cada categoría junto con la cantidad de productos que posee.
Ordenar de mayor a menor cantidad.
Debe utilizar:
● COUNT()
● GROUP BY
● ORDER BY

<img width="418" height="90" alt="image" src="https://github.com/user-attachments/assets/66d03868-b866-43a4-be58-a439895a36df" />


##  4. Facturación por empleado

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

<img width="470" height="88" alt="image" src="https://github.com/user-attachments/assets/22bd8dad-2867-4607-bede-c392ed39ba36" />


## 5. Productos por encima del promedio

Mostrar los productos cuyo precio sea superior al precio promedio de todos los
productos.
Mostrar:
● Producto.
● Precio.
Debe utilizar una subconsulta y AVG().

<img width="440" height="101" alt="image" src="https://github.com/user-attachments/assets/908e5b23-c1b5-4ce4-8ac9-edc96f54de2f" />

