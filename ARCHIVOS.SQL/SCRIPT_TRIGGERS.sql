use gaseosasValle;

-- TRIGGERS

delimiter //
create trigger tr_actualizar_stock
after insert on detalle_pedido
for each row 
begin
	update productos 
	set stock_actual = stock_actual - new.cantidad
	where id_producto = new.id_producto;
	
end //
delimiter ;

-- INSERTAR NUEVO PRODUCTO EN LA TABLA PRODUCTOS

INSERT INTO productos (nombre, id_categoria, precio, volumen_ml, stock_actual, stock_min)
VALUES ('Gaseosa Manzana 500ml', 1, 3500.00, 500, 100, 10);

-- INSERTAR NUEVO PRODUCTO EN DETALLE PEDIDO

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, subtotal) 
VALUES (1, 11, 10, 35000.00);

-- TRIGGER(DESCUENTO EN EL STOCK)

SELECT stock_actual, ID_PRODUCTO FROM productos WHERE id_producto = 11;


--  actualizar el campo precio en la tabla productos, registra la fecha, 
-- el precio anterior y el nuevo en una tabla auditoria_precios.
delimiter //

create trigger tr_auditar_cambio_precio
after update on productos
for each row 
begin
	if old.precio <> new.precio then
		insert into auditoria_precios (id_producto, precio_viejo, precio_nuevo, fecha_cambio) values(old.id_producto, old.precio, new.precio, now());
	end if;
end //
delimiter ;

-- Actualizar precio
UPDATE productos SET precio = 4000 WHERE id_producto = 1;

-- Registro en tabla auditoria
SELECT * FROM auditoria_precios;




