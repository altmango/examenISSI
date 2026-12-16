DELIMITER //

CREATE TRIGGER t_limitar_importe_pedidos_de_menores
BEFORE INSERT ON lineaspedido -- Antes de insertar, ya que si el pedido supera los 500€ no será una linea pedido válida
FOR EACH ROW
BEGIN
	-- Declaramos las variables necesarias
	DECLARE v_precioTotalPedido DECIMAL(10,2);
	DECLARE v_edadCliente INT;
	
	-- Obtener la edad del cliente asociado al pedido
	SELECT TIMESTAMPDIFF(YEAR, c.fechaNacimiento, CURDATE()) INTO v_edadCliente -- Guardamos la edad del cliente en una variable
	FROM Pedidos p
	JOIN Clientes c ON p.clienteId = c.id
	WHERE p.id = NEW.pedidoId;
	
	-- Obtenemos el precio total del pedido que se va a insertar en lineasPedido
	SELECT SUM(lp.unidades * lp.precio) INTO v_precioTotalPedido -- Guardamos el precio en una variable
	FROM Lineaspedido lp
	WHERE lp.pedidoId = NEW.pedidoId;
	
	-- Si el pedido es realizado por alguien menor de 18 años y el precio total es mayor a 500€: Error!
	IF v_edadCliente < 18 AND v_precioTotalPedido > 500.0 THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Los pedidos realizados por menores no pueden superar los 500€';
	END IF;
	
END//

DELIMITER ;