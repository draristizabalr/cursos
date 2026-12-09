-- INNER JOIN

SELECT
	p.cliente_id,
	concat(c.nombre, ' ', c.apellido) AS nombre_cliente,
--	c.apellido AS apellido_cliente,
	COUNT(*) AS pedidos_2024
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.cliente_id
WHERE EXTRACT(YEAR FROM p.fecha_pedido) = 2024
GROUP BY p.cliente_id, c.nombre, c.apellido
HAVING COUNT(*) > 3
ORDER BY pedidos_2024 DESC;

-- LEFT JOIN: identificar clientes sin pedidos
SELECT 
	c.nombre AS nombre,
	c.email AS email
FROM clientes c
LEFT JOIN pedidos p ON c.cliente_id = p.cliente_id
WHERE p.pedido_id IS NULL 
ORDER BY c.nombre;

-- Tarea
-- pedido_id, nombre cliente, nombre sucursal, pais y el total de cada pedido
SELECT
	pe.pedido_id,
	concat(c.nombre, ' ', c.apellido) AS nombre_cliente,
	s.nombre_sucursal,
	pa.nombre_pais AS pais,
	pe.total AS total_pedido
FROM pedidos pe 
INNER JOIN clientes c ON pe.cliente_id = c.cliente_id
INNER JOIN sucursales s ON pe.sucursal_id = s.sucursal_id
INNER JOIN paises pa ON s.pais_id = pa.pais_id;

-- todos los clientes que no hicieron pedidos, cuenta cuantos son y calcula el porcentaje que representa sobre el total de clientes
SELECT
	c.cliente_id,
	concat(c.nombre, ' ', c.apellido) AS nombre_cliente
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.cliente_id
WHERE p.pedido_id IS NULL
ORDER BY c.cliente_id;
