INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES
(1, 'Computadores', 'Computadores portatiles, monitores y equipos relacionados'),
(2, 'Celulares', 'Telefonos inteligentes de diferentes marcas'),
(3, 'Accesorios', 'Perifericos y accesorios para equipos tecnologicos'),
(4, 'Audio', 'Dispositivos de sonido y comunicacion');

INSERT INTO cliente (id_cliente, nombre, apellido, documento, telefono, correo) VALUES
(1, 'Laura', 'Martinez', '1001001001', '3001112233', 'laura.martinez@email.com'),
(2, 'Carlos', 'Gomez', '1001001002', '3002223344', 'carlos.gomez@email.com'),
(3, 'Ana', 'Torres', '1001001003', '3003334455', 'ana.torres@email.com'),
(4, 'Daniel', 'Rojas', '1001001004', '3004445566', 'daniel.rojas@email.com');

INSERT INTO empleado (id_empleado, nombre, apellido, cargo, telefono, correo) VALUES
(1, 'Sofia', 'Ramirez', 'Asesora de ventas', '3101112233', 'sofia.ramirez@tienda.com'),
(2, 'Juan', 'Perez', 'Asesor de ventas', '3102223344', 'juan.perez@tienda.com'),
(3, 'Mariana', 'Lopez', 'Asesora de ventas', '3103334455', 'mariana.lopez@tienda.com'),
(4, 'Andres', 'Castro', 'Asesor de ventas', '3104445566', 'andres.castro@tienda.com');

INSERT INTO producto (id_producto, nombre, precio, stock, id_categoria) VALUES
(1, 'Laptop Lenovo IdeaPad', 2500000.00, 8, 1),
(2, 'Laptop HP Pavilion', 3200000.00, 6, 1),
(3, 'Monitor LG 24 pulgadas', 850000.00, 12, 1),
(4, 'Samsung Galaxy A55', 1800000.00, 10, 2),
(5, 'iPhone 15', 4200000.00, 5, 2),
(6, 'Xiaomi Redmi Note 13', 1100000.00, 14, 2),
(7, 'Teclado Mecanico', 280000.00, 20, 3),
(8, 'Mouse Logitech', 150000.00, 25, 3),
(9, 'Webcam Logitech', 320000.00, 18, 3),
(10, 'Audifonos Sony', 650000.00, 15, 4),
(11, 'Parlante JBL', 750000.00, 9, 4),
(12, 'Microfono HyperX', 480000.00, 11, 4);

INSERT INTO venta (id_venta, fecha, id_cliente, id_empleado) VALUES
(1, '2026-08-01 09:10:00', 1, 1),
(2, '2026-08-03 11:30:00', 2, 1),
(3, '2026-08-05 14:20:00', 3, 2),
(4, '2026-08-07 16:00:00', 4, 2),
(5, '2026-08-10 10:15:00', 1, 3),
(6, '2026-08-12 15:40:00', 2, 3),
(7, '2026-08-15 09:45:00', 3, 4),
(8, '2026-08-18 13:25:00', 4, 4);

INSERT INTO detalle_venta (id_venta, id_producto, cantidad, subtotal) VALUES
(1, 1, 1, 2500000.00),
(1, 8, 1, 150000.00),
(2, 7, 2, 560000.00),
(2, 10, 1, 650000.00),
(3, 5, 1, 4200000.00),
(3, 9, 1, 320000.00),
(4, 11, 1, 750000.00),
(4, 12, 1, 480000.00),
(5, 4, 1, 1800000.00),
(5, 8, 2, 300000.00),
(6, 6, 1, 1100000.00),
(6, 7, 1, 280000.00),
(7, 3, 1, 850000.00),
(7, 9, 1, 320000.00),
(8, 10, 1, 650000.00);
