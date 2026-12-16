-- 2.1
SELECT u.nombre AS nombre_empleado, p.fechaRealizacion, c.nombre AS nombre_cliente
FROM pedidos p
LEFT JOIN Empleados e ON p.empleadoId = e.id -- Left join ya que solo queremos los pedidos de los empleados
LEFT JOIN Usuarios u ON e.usuarioId = u.id
JOIN Clientes cl ON p.clienteId = cl.id
JOIN Usuarios c ON cl.usuarioId = c.id
WHERE MONTH(p.fechaRealizacion) = MONTH(CURDATE()) AND YEAR(p.fechaRealizacion) = YEAR(CURDATE());

-- 2.2
SELECT u.nombre AS nombre_cliente, SUM(lp.unidades) AS unidades, SUM(lp.unidades*lp.precio) AS importeTotal
FROM LineasPedido lp
JOIN Pedidos p ON p.id = lp.pedidoId
JOIN Clientes c ON p.clienteId = c.id
JOIN Usuarios u ON c.usuarioId = u.id
WHERE p.fechaRealizacion >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
GROUP BY u.id -- Agrupamos por usuarios (clientes)
HAVING COUNT(p.id) > 5; -- Tras agrupar, nos quedamos solo con los clientes que hayan realizado mas de cinco pedidos
