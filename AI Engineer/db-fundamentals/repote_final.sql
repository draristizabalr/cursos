-- Reporte real final

-- Reporte 1 por pais
-- 1. Cuantos pedidos se realizaron
-- 2. Cuantos clientes únicos compraron
-- 3. El total de ventas
-- 4. El tiquet promedio

SELECT 	
	pa.nombre_pais,
	COUNT(DISTINCT p.pedido_id) 			AS total_pedidos,
	COUNT(DISTINCT c.cliente_id) 			AS clientes_unicos,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario),
		'FM$999,999,999.00') 				AS monto_total,
	TO_CHAR(AVG(dp.cantidad * dp.precio_unitario),
		'FM$999,999,999.00') 				AS ticket_promedio
FROM pedidos p
INNER JOIN sucursales s 		ON p.sucursal_id = s.sucursal_id
INNER JOIN paises pa 			ON s.pais_id = pa.pais_id
INNER JOIN clientes c 			ON p.cliente_id = c.cliente_id
INNER JOIN detalle_pedidos dp 	ON p.pedido_id = dp.pedido_id 
GROUP BY pa.nombre_pais
ORDER BY SUM(dp.cantidad * dp.precio_unitario)DESC;

-- Reporte 2 por mes
-- 1. Cuanto pedidos
-- 2. Monto total

SELECT
	TO_CHAR(p.fecha_pedido, 'YYYY-MM') AS periodo,
	COUNT(DISTINCT p.pedido_id)AS pedidos,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario),SELECT 
	pa.nombre_pais,
	COUNT(DISTINCT p.pedido_id) AS cantidad_pedidos,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario),
		'FM$999,999,999.00') AS monto_recaudado
FROM pedidos p 
INNER JOIN detalle_pedidos dp ON dp.pedido_id = p.pedido_id
INNER JOIN sucursales s ON s.sucursal_id = p.sucursal_id
INNER JOIN paises pa ON pa.pais_id = s.pais_id
GROUP BY pa.pais_id
HAVING SUM(dp.cantidad * dp.precio_unitario) > 10000
ORDER BY SUM(dp.cantidad * dp.precio_unitario) DESC;
		'FM$999,999,999.00') AS monto_total
FROM pedidos p
INNER JOIN detalle_pedidos dp ON p.pedido_id = dp.pedido_id
GROUP BY periodo
ORDER BY periodo ASC;

-- Reporte 3 top 10 productos más vendidos, la categoría del producto y el recaudo total de este
SELECT
	po.nombre_producto				AS nombre_producto,
	c.nombre_categoria				AS nombre_categoria,
	SUM(dp.cantidad) 				AS ventas_producto,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario), 
		'FM$999,999,999.00') 		AS recaudo_total
FROM pedidos p
INNER JOIN detalle_pedidos dp 		ON p.pedido_id = dp.pedido_id
INNER JOIN productos po 			ON dp.producto_id = po.producto_id
INNER JOIN categorias c 			ON po.categoria_id = c.categoria_id
GROUP BY po.nombre_producto, c.categoria_id
ORDER BY ventas_producto DESC
LIMIT 10;

-- Reporte 4: Las categorías que han recaudado más de $10000 en total

SELECT
	c.nombre_categoria 						AS nombre_categoria,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario),
		'FM$999,999,999.00') AS recaudo_total
FROM categorias c
INNER JOIN productos p ON c.categoria_id = p.categoria_id
INNER JOIN detalle_pedidos dp ON p.producto_id = dp.producto_id
INNER JOIN pedidos pe ON dp.pedido_id = pe.pedido_id
GROUP BY c.categoria_id
HAVING SUM(dp.cantidad * dp.precio_unitario) > 10000
ORDER BY SUM(dp.cantidad * dp.precio_unitario) DESC;

-- Reporte 5: Dashboard completo de Tienda Latam
SELECT
	'Países activos' AS indicador, COUNT(DISTINCT pais_id)::TEXT AS valor FROM sucursales
UNION ALL
SELECT 'Sucursales', COUNT(*)::TEXT FROM sucursales
UNION ALL
SELECT 'Empleados', COUNT(*)::TEXT FROM empleados
UNION ALL
SELECT 'Clientes activos', COUNT(*)::TEXT FROM clientes WHERE activo = TRUE
UNION ALL
SELECT 'Productos' , COUNT(*)::TEXT FROM productos
UNION ALL
SELECT 'Pedidos totales', COUNT(*)::TEXT FROM pedidos
UNION ALL
SELECT 'Líneas de detalle', COUNT(*)::TEXT FROM detalle_pedidos;

-- Tarea
-- Mostrar los paises que más recaudaron más de $10000 en ventas totales, con cantidad de pedidos totales y cantidad de clientes activos
SELECT 
	pa.nombre_pais,
	COUNT(DISTINCT p.pedido_id) AS cantidad_pedidos,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario),
		'FM$999,999,999.00') AS monto_recaudado,
	COUNT(DISTINCT c.cliente_id) AS cantidad_clientes
FROM pedidos p 
INNER JOIN detalle_pedidos dp ON dp.pedido_id = p.pedido_id
INNER JOIN sucursales s ON s.sucursal_id = p.sucursal_id
INNER JOIN paises pa ON pa.pais_id = s.pais_id
INNER JOIN clientes c ON c.cliente_id = p.cliente_id
WHERE c.activo = TRUE
GROUP BY pa.pais_id
HAVING SUM(dp.cantidad * dp.precio_unitario) > 10000
ORDER BY SUM(dp.cantidad * dp.precio_unitario) DESC;

-- La cantidad de pedidos y el recaudo total de cada categoría
SELECT
	c.nombre_categoria,
	COUNT(DISTINCT p.pedido_id) AS cantidad_pedidos,
	SUM(dp.cantidad * dp.precio_unitario) AS recaudo_total
FROM pedidos p
INNER JOIN detalle_pedidos dp ON dp.pedido_id = p.pedido_id
INNER JOIN productos pr ON pr.producto_id = dp.producto_id
INNER JOIN categorias c ON c.categoria_id = pr.categoria_id
GROUP BY c.categoria_id
ORDER BY SUM(dp.cantidad * dp.precio_unitario) DESC;