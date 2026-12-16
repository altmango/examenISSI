-- 2.1
SELECT p.nombre, lp.precio, lp.unidades
FROM LineasPedido lp
JOIN productos p ON p.id = lp.productoId
ORDER BY lp.unidades DESC -- Ordenamos de mayor a menor unidades del producto
LIMIT 5; -- Nos quedamos con las cinco primeras

-- 2.2
SELECT 
	u.nombre, 
   p.fechaRealizacion, 
	SUM(lp.precio * lp.unidades) AS precioTotal, 
	SUM(lp.unidades) AS unidadesTotales
FROM Pedidos p
LEFT JOIN Empleados e ON e.id = p.empleadoId 
LEFT JOIN Usuarios u ON u.id = e.usuarioId
JOIN LineasPedido lp ON lp.pedidoId = p.id
WHERE TIMESTAMPDIFF(DAY, p.fechaRealizacion, CURDATE()) > 7
GROUP BY p.id;