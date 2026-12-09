-- Categorias con más de 5 productos

SELECT 
	categoria_id,
	COUNT(*) AS cantidad_productos
FROM productos
GROUP BY categoria_id
HAVING COUNT(*) > 5;

SELECT
	cliente_id,
	COUNT(*) AS pedidos_2024
FROM pedidos
WHERE EXTRACT(YEAR FROM fecha_pedido) = 2024
GROUP BY cliente_id
HAVING COUNT(*) > 3
ORDER BY pedidos_2024 DESC;

-- Tarea

-- Las categorías con más de 5 productos
SELECT
	categoria_id AS categoria,
	COUNT(*) AS cantidad_productos
FROM productos p
GROUP BY categoria
HAVING COUNT(*) > 5
ORDER BY categoria ASC;

-- Los paises con más de 10 clientes
SELECT
	pais_id AS pais,
	COUNT(*) AS cantidad_clientes
FROM clientes
GROUP BY pais 
HAVING COUNT(*) > 1
ORDER BY cantidad_clientes DESC;

-- Los clientes que realizaron más de 3 pedidos
SELECT
	p.cliente_id AS cliente,
	COUNT(*) AS cantidad_pedidos
FROM pedidos p 
GROUP BY cliente
HAVING COUNT(*) > 3
ORDER BY cantidad_pedidos DESC;

