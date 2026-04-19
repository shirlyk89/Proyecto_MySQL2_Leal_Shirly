use gaseosasValle;

-- CONSULTAS

-- 1. Consultar los productos con stock por debajo del mínimo.

SELECT nombre, stock_actual, stock_min FROM productos WHERE stock_actual < stock_min;

-- 2. Consultar los pedidos realizados entre dos fechas (BETWEEN)

SELECT * FROM cliente_pedido WHERE fecha_pedido BETWEEN '2026-04-10' AND '2026-04-12';

-- 3. Listar los productos más vendidos (con JOIN y GROUP BY).

SELECT p.nombre, SUM(dp.cantidad) AS total_vendido FROM productos p JOIN detalle_pedido dp ON p.id_producto = dp.id_producto
GROUP BY p.nombre
ORDER BY total_vendido DESC;

-- 4. Mostrar clientes y la cantidad de pedidos realizados.

SELECT c.nombre_completo, COUNT(cp.id_pedido) AS numero_pedidos FROM clientes c
LEFT JOIN cliente_pedido cp ON c.id_cliente = cp.id_cliente
GROUP BY c.nombre_completo;

-- 5. Buscar clientes por nombre parcial usando LIKE.

SELECT * FROM clientes WHERE nombre_completo LIKE '%Hanna%';

-- 6. Consultar productos de ciertas categorías usando IN.

SELECT nombre, id_categoria FROM productos WHERE id_categoria IN (1, 2, 5);

-- 7. Mostrar el cliente con mayor número de pedidos (subconsulta)

SELECT nombre_completo FROM clientes WHERE id_cliente = (
    SELECT id_cliente 
    FROM cliente_pedido 
    GROUP BY id_cliente 
    ORDER BY COUNT(*) DESC 
    LIMIT 1
);

-- 8. Consultar pedidos y sus totales agrupados por sede.

SELECT s.nombre, SUM(cp.total_con_iva) AS venta_total FROM sede s
JOIN cliente_pedido cp ON s.id_sede = cp.id_sede
GROUP BY s.nombre;

SELECT id_pedido, total_con_iva FROM cliente_pedido;
UPDATE cliente_pedido 
SET total_con_iva = fn_calcular_total_con_iva(id_pedido);
