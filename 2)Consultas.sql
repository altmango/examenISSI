-- 2.1 Devuelva el nombre del producto, nombre del tipo de producto, y precio unitario al que se vendieron los productos digitales 

SELECT p.nombre, tp.nombre, lp.precio 
FROM productos p
	JOIN tiposproducto tp ON p.tipoProductoId = tp.id
	JOIN lineaspedido lp ON p.id = lp.productoId
WHERE tp.nombre LIKE 'Digitales';

-- 2.2 Consulta que devuelva el nombre del empleado, el número de pedidos de más de 500 euros gestionados en este año y el importe total de 
-- cada uno de ellos, ordenados de mayor a menor importe gestionado. Los empleados que no hayan gestionado ningún pedido, también deben aparecer. 


SELECT u.nombre AS nombre, COUNT(p.id) AS numPedidos, SUM(lp.precio * lp.unidades) AS importeTotal 
FROM usuarios u
	JOIN empleados e ON u.id = e.usuarioId
	LEFT JOIN pedidos p ON e.id = p.empleadoId -- left join ya que quiero todos los empleados (hayan gestionado o no un pedido)
	JOIN lineaspedido lp ON p.id = lp.pedidoId -- right join si hubiera querido todas las lineaspedido
WHERE p.id IN (SELECT id 
	  			FROM vistaImportesPedidos
				WHERE importe > 500 AND YEAR(fechaRealizacion) = YEAR(CURDATE())
				)
GROUP BY e.id
ORDER BY importeTotal DESC;

-- vista para obtener los importes de cada pedido (hay que compilarla antes de usarla: 
-- pulsar encima -> ejecutar consulta actual -> recargar la base de datos)
CREATE OR REPLACE VIEW vistaImportesPedidos
  AS
	SELECT p1.id AS id, p1.fechaRealizacion AS fechaRealizacion, SUM(lp1.precio*lp1.unidades) AS importe
	FROM pedidos p1 JOIN lineaspedido lp1 ON p1.id = lp1.pedidoId
	GROUP BY p1.id;
