-- fUNCTIONS 

use gaseosasValle;

-- Calcular IVA de cada producto

delimiter //
create function fn_calcular_total_con_iva(id_p int)
returns decimal(10,2)
DETERMINISTIC
begin
	
	declare p_subtotal decimal(10,2);
	declare precio_final decimal(10,2);
	
	select sum(subtotal) into p_subtotal from detalle_pedido where id_pedido = id_p;
	
	if p_subtotal is null then 
	set p_subtotal = 0;
	end if;
	
	set precio_final = p_subtotal * 1.19;
	return precio_final;
	
end //
delimiter ;

update detalle_pedido d
join productos p on d.id_producto = p.id_producto 
set d.subtotal = p.precio * d.cantidad;

-- actualizar tabla cliente_pedido
update cliente_pedido cp
set total_sin_iva = (select sum(dp.subtotal) from detalle_pedido dp where cp.id_pedido = dp.id_pedido);


-- todos los precios con IVA
select id_pedido, fn_calcular_total_con_iva(id_pedido) as total_calculado from cliente_pedido;


--  Calcula el total con IVA del pedido (19%) a partir de la suma de subtotales

DELIMITER //
CREATE FUNCTION totalIVA(p_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_sum_subtotal DECIMAL(10,2);
    DECLARE v_solo_iva DECIMAL(10,2);

    SELECT SUM(subtotal) INTO v_sum_subtotal 
    FROM detalle_pedido WHERE id_pedido = p_id;
   
    IF v_sum_subtotal IS NULL THEN
        SET v_sum_subtotal = 0;
    END IF;


    SET v_solo_iva = v_sum_subtotal * 0.19;
  
    RETURN v_solo_iva;
END //
DELIMITER ;

SELECT  id_pedido, total_sin_iva, totalIVA(id_pedido) AS valor_del_impuesto, fn_calcular_total_con_iva(id_pedido) AS total_a_pagar
FROM cliente_pedido;


-- VALIDAR STOCK

delimiter //
create function fn_validar_stock(id_p int)
returns varchar(50)
deterministic 
begin
	declare stock_act int;
	declare f_stock_min int;
	declare mensaje varchar(50);
	select stock_actual, stock_min into stock_act, f_stock_min from productos where id_producto = id_p;
	if stock_act < f_stock_min then
		set mensaje = 'Pocas unidades disponibles';
	else set mensaje = 'Disponible';
	end if;
	
	return mensaje;
	
end //
delimiter ; 

select id_producto, stock_actual, stock_min, fn_validar_stock(id_producto) as 'disponibilidad en stock' from productos;



