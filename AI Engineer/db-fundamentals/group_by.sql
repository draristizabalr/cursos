-- COUNT básico: cuántos clientes hay
SELECT COUNT(*) AS total_clientes FROM clientes;

-- COUNT filtrando NULLs
SELECT 
	COUNT(*) AS total_clientes,
	COUNT(telefono) AS con_telefono
FROM clientes;

-- GROUP BY básico: pedidos por cliente
SELECT 
	cliente_id,
	COUNT(*) AS cantidad_pedidos
FROM 
	pedidos
GROUP BY cliente_id
ORDER BY cantidad_pedidos DESC
LIMIT 10;

SELECT * FROM pedidos;

-- GROUP BY con fecha: pedidos por mes
SELECT
	EXTRACT(YEAR FROM fecha_pedido) AS anio,
	EXTRACT(MONTH FROM fecha_pedido) AS mes,
	COUNT(*) AS pedidos_en_mes,
FROM
	pedidos
GROUP BY EXTRACT(YEAR FROM fecha_pedido), EXTRACT(MONTH FROM fecha_pedido)
ORDER BY anio, mes;

-- GROUP BY con fecha: pedidos por mes y total recaudado
SELECT
	EXTRACT(YEAR FROM fecha_pedido) AS anio,
	EXTRACT(MONTH FROM fecha_pedido) AS mes,
	COUNT(*) AS pedidos_en_mes,
	SUM(total) AS total_pedidos
FROM
	pedidos
GROUP BY anio, mes
ORDER BY anio, mes;

-- Cantidad de clientes activos por pais
SELECT
	COUNT(activo) AS total_clientes,
	pais_id AS pais
FROM
	clientes
GROUP BY pais
ORDER BY pais ASC;

-- Precio medio y precio máximo, agrupados por categoría
SELECT
	categoria_id AS categoria,
	AVG(precio) AS precio_medio,
	MAX(precio) AS precio_maximo
FROM
	productos
GROUP BY categoria_id
ORDER BY categoria_id ASC;

-- Total de pedido agrupados por mes, usando EXTRACT FROM MONTH
SELECT
	EXTRACT(MONTH FROM fecha_pedido) AS mes,
	COUNT(*) AS total_pedidos
FROM
	pedidos
GROUP BY mes
ORDER BY mes ASC;
