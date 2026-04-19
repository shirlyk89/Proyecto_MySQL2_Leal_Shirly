use gaseosasValle;

-- VIEWS 

-- 1. vista_resumen_pedidos_por_sede

drop view resumen_pedidos_por_sede;

create view resumen_pedidos_por_sede as select s.nombre as 'Nombre sede', 
s.id_sede, count(cp.id_pedido) as 'total pedidos'
from sede s left join cliente_pedido cp on cp.id_sede = s.id_sede 
group by s.id_sede, s.nombre;

SELECT * FROM resumen_pedidos_por_sede;

-- 2. Muestra la cantidad total de pedidos y ventas por sede.

create view Cant_total_pedidos_ventas_sede as select s.nombre as 'Sede', count(cp.id_pedido) as 'Numero total de pedidos', sum(cp.total_con_iva) as 'Ingresos totales' from sede s left join cliente_pedido cp on cp.id_sede = s.id_sede group by s.nombre; 

SELECT * FROM Cant_total_pedidos_ventas_sede;

-- 3. Listar los productos más vendidos (con JOIN y GROUP BY)

create view productos_mas_vendidos as select p.nombre as 'producto', sum(dp.cantidad) as 'Total vendido' 
from productos p left join detalle_pedido dp on dp.id_producto = p.id_producto 
group by p.nombre order by sum(dp.cantidad) desc;

SELECT * FROM productos_mas_vendidos;

-- 4.  Lista productos con stock_actual <= stock_minimo.

create view prod_stockAct_menor_stockMin as select nombre as 'producto', id_producto, stock_actual as 'stock igual o menor al minimo' 
from productos where stock_actual <= stock_min;

update productos set stock_actual = 6 where id_producto = 2;
SELECT * FROM prod_stockAct_menor_stockMin ;

-- 5. vista_clientes_activos

create view clientes_activos as select distinct cp.id_cliente, c.nombre_completo as 'Nombre del cliente' 
from cliente_pedido cp inner join clientes c on cp.id_cliente = c.id_cliente; 

SELECT * FROM  clientes_activos;

-- 6. Muestra clientes con al menos un pedido registrado.

create view clientes_min_pedido as select c.nombre_completo as 'Nombre del cliente', count(cp.id_pedido) as 'Numero de pedidos' from cliente_pedido cp inner join clientes c on cp.id_cliente = c.id_cliente  where id_pedido >= 1 group by c.nombre_completo;

-- añadir otro pedido al cliente id = 5
INSERT INTO cliente_pedido (id_cliente, id_sede, fecha_pedido, total_sin_iva, total_con_iva) 
VALUES (5, 1, NOW(), 0, 0);

SELECT * FROM  clientes_min_pedido;

