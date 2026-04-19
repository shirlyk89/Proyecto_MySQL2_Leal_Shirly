create database if not exists gaseosasValle;

use gaseosasValle;

CREATE TABLE if not exists productos(
    id_producto INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    id_categoria INT unsigned NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    volumen_ml INT NOT NULL,
    stock_actual INT NOT NULL,
    stock_min INT NOT NULL,
    foreign key(id_categoria) references categorias(id_categoria)
);

-- INSERT PRODUCTOS

INSERT INTO productos (nombre, id_categoria, precio, volumen_ml, stock_actual, stock_min) 
VALUES 
('Cola Clásica Mega-Pack', 1, 12000.00, 3125, 400, 50),     -- Cat 1: Cola
('Gaseosa Uva Personal', 2, 1800.00, 400, 900, 100),       -- Cat 2: Sabores
('Agua con Gas Premium', 3, 2200.00, 500, 1500, 200),      -- Cat 3: Aguas
('Néctar de Pera Caja', 4, 3500.00, 1000, 500, 80),        -- Cat 4: Jugos
('Energizante Fire Shot', 5, 6000.00, 250, 300, 40),       -- Cat 5: Energizantes
('Hidratante Mandarina', 6, 3800.00, 600, 700, 100),       -- Cat 6: Hidratantes
('Té Negro Durazno', 7, 2900.00, 500, 650, 120),           -- Cat 7: Tés
('Soda Cristal Mezclador', 8, 2000.00, 300, 1100, 150),    -- Cat 8: Mezcladores
('Cola Light Lata', 9, 2600.00, 330, 850, 150),            -- Cat 9: Línea Zero
('Pack Familiar 6 Unidades', 10, 25000.00, 9000, 200, 30); -- Cat 10: Presentación Familiar





CREATE TABLE if not exists clientes(
    id_cliente INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(50) NOT NULL,
    identificacion VARCHAR(15) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(40) NOT NULL
);


-- INSERTS EN CLIENTES

INSERT INTO clientes (nombre_completo, identificacion, direccion, telefono, email) 
VALUES 
('Alejandro Magno', 'ID-102030', 'Calle 10 #5-20', '+57 3102223344', 'alejo.m@mail.com'),
('Beatriz Pinzón', '88776655', 'Av. Inter 45-12', '601 444 5566', 'betty.p@eco.com.co'),
('Carlos Santana', '123456789', 'Carrera 7 #100-1', '300 987 6543', 'carlos.s@musica.net'),
('Diana Prince', 'WW-1941', 'Isla Paraíso 001', '+1 555 0123', 'diana.p@justice.org'),
('Eduardo Manostijeras', '99887711', 'Calle de la Colina', '315 777 8899', 'edu.m@jardin.es'),
('Fabiola Martínez', '52443322', 'Transversal 88 #9', '602 333 4455', 'fabiola.m@pyme.co'),
('Gustavo Cerati', 'ARG-7788', 'Av. Alcorta 1200', '+54 11 4567', 'g.cerati@stereo.com'),
('Hanna Montana', '90908070', 'Malibu Beach 50', '555-0198', 'hanna.m@disney.com'),
('Igor Volkov', 'RU-5544', 'Plaza Roja 5-A', '+7 900 123 45', 'i.volkov@it.ru'),
('Julia Roberts', '44332211', 'Hollywood Blvd 10', '212-555-0000', 'julia.r@cinema.com');


select * from clientes;


CREATE TABLE if not exists cliente_pedido(
    id_pedido INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    fecha_pedido DATE NOT NULL,
    id_cliente INT unsigned NOT NULL,
    id_sede INT unsigned,
    total_sin_iva DECIMAL(10, 2) NOT NULL,
    total_con_iva DECIMAL(10, 2) NOT NULL,
    foreign key(id_sede) references sede(id_sede),
    foreign key(id_cliente) references clientes(id_cliente)
);


-- INSERT CLIENTE_PEDIDO

INSERT INTO cliente_pedido (fecha_pedido, id_cliente, id_sede, total_sin_iva, total_con_iva) 
VALUES 
('2026-04-10', 1, 1, 150000.00, 178500.00),
('2026-04-10', 2, 2, 45200.00, 53788.00),
('2026-04-11', 3, 3, 89000.00, 105910.00),
('2026-04-11', 4, 4, 210500.00, 250495.00),
('2026-04-12', 5, 5, 12300.00, 14637.00),
('2026-04-12', 6, 6, 67400.00, 80206.00),
('2026-04-13', 7, 7, 300000.00, 357000.00),
('2026-04-14', 8, 8, 15600.00, 18564.00),
('2026-04-15', 9, 9, 54200.00, 64498.00),
('2026-04-16', 10, 10, 98000.00, 116620.00);

update cliente_pedido set total_con_iva = 0;
select total_con_iva from cliente_pedido;


CREATE TABLE if not exists detalle_pedido(
    id_detalle_pedido INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT unsigned NOT NULL,
    id_producto INT unsigned NOT NULL,
    cantidad INT NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    foreign key(id_pedido) references cliente_pedido(id_pedido),
    foreign key(id_producto) references productos(id_producto)
);


-- INSERT DETALLE_PEDIDO

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, subtotal) 
VALUES 
(7, 3, 10, 22000.00),  -- Pedido 7 lleva Agua con Gas (Prod 3)
(1, 10, 5, 125000.00), -- Pedido 1 lleva Pack Familiar (Prod 10)
(10, 2, 15, 27000.00), -- Pedido 10 lleva Gaseosa Uva (Prod 2)
(4, 8, 20, 40000.00),  -- Pedido 4 lleva Soda Mezclador (Prod 8)
(2, 5, 4, 24000.00),   -- Pedido 2 lleva Energizante (Prod 5)
(9, 1, 8, 96000.00),   -- Pedido 9 lleva Cola Clásica Mega (Prod 1)
(3, 7, 12, 34800.00),  -- Pedido 3 lleva Té Negro (Prod 7)
(8, 4, 10, 35000.00),  -- Pedido 8 lleva Néctar de Pera (Prod 4)
(5, 9, 25, 65000.00),  -- Pedido 5 lleva Cola Light Lata (Prod 9)
(6, 6, 12, 45600.00);  -- Pedido 6 lleva Hidratante Mandarina (Prod 6)

select * from detalle_pedido;



CREATE TABLE if not exists sede(
    id_sede INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    capacidad_almacenamiento INT NOT NULL,
    encargado INT NOT NULL
);

-- INSERT SEDE

INSERT INTO sede (nombre, ubicacion, capacidad_almacenamiento, encargado) 
VALUES 
('Bodega Central Norte', 'Zona Industrial Calle 80 #10-20', 50000, 101),
('Centro Distribución Sur', 'Av. Sur con Calle 45 Corner', 35000, 102),
('Sede Logística Oriente', 'Carrera 15 #32-10', 20000, 103),
('Punto Despacho Occidente', 'Transversal 99 #4-55', 15000, 104),
('Almacén Regional Centro', 'Calle Principal #5-12', 40000, 105),
('Bodega Satélite Puerto', 'Zona Portuaria Bodega 4', 60000, 106),
('Centro de Acopio Llanos', 'Km 5 Vía Principal', 25000, 107),
('Distribuidora Costa Azul', 'Calle del Mar 10-01', 30000, 108),
('Sede Montaña Elevada', 'Sector Industrial Los Alpes', 12000, 109),
('Bodega Urbana Express', 'Calle 127 #19-45', 8000, 110);


select * from sede;


CREATE TABLE auditoria_precios(
    id_auditoria INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `id_producto INT unsigned NOT NULL,
    `precio_viejo` DECIMAL(10, 2) NOT NULL,
    `precio_nuevo` DECIMAL(10, 2) NOT NULL,
    `fecha_cambio` DATETIME NOT NULL,
    foreign key(id_producto) references productos(id_producto)
);







CREATE TABLE if not exists categorias(
    id_categoria INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL
);

-- INSERT CATEGORIAS

INSERT INTO categorias (nombre) 
VALUES 
('Bebidas Carbonatadas Cola'),
('Bebidas Carbonatadas Sabores'),
('Aguas Minerales y Con Gas'),
('Jugos y Bebidas de Fruta'),
('Bebidas Energizantes'),
('Bebidas Hidratantes/Deportivas'),
('Tés y Cafés Listos para Beber'),
('Sodas y Mezcladores'),
('Línea Zero y Sin Azúcar'),
('Bebidas en Presentación Familiar');




ALTER TABLE
    `cliente_pedido` ADD CONSTRAINT `cliente_pedido_id_cliente_foreign` FOREIGN KEY(`id_cliente`) REFERENCES `clientes`(`id_cliente`);
   
ALTER TABLE cliente_pedido ADD FOREIGN KEY(id_sede) REFERENCES sede(id_sede);

ALTER TABLE
    `detalle_pedido` ADD CONSTRAINT `detalle_pedido_id_pedido_foreign` FOREIGN KEY(`id_pedido`) REFERENCES `cliente_pedido`(`id_pedido`);
ALTER TABLE
    `detalle_pedido` ADD CONSTRAINT `detalle_pedido_id_pedido_foreign` FOREIGN KEY(`id_pedido`) REFERENCES `productos`(`id_producto`);
ALTER TABLE
    `productos` ADD CONSTRAINT `productos_id_categoria_foreign` FOREIGN KEY(`id_categoria`) REFERENCES `categorias`(`id_categoria`);
   
   alter table productos modify id_categoria int unsigned;



ALTER TABLE
    `auditoria_precios` ADD CONSTRAINT `auditoria_precios_id_producto_foreign` FOREIGN KEY(`id_producto`) REFERENCES `productos`(`id_producto`);
    
