DELIMITER //

	CREATE PROCEDURE bonificar_pedido_retrasado(
		IN p_pedidoId INT,
		IN p_nuevoEmpleadoId INT
	)
	
	BEGIN
	
		-- Declaramos variables necesarias
		DECLARE v_antiguoEmpleadoId INT;
		DECLARE 
		DECLARE
		
		-- Obtenemos el empleado al que está asociado el pedido
		SELECT p.empleadoId INTO v_antiguoEmpleadoId -- Guardamos el id del empleado gestor del pedido en una varaible
		FROM pedidos 
		WHERE p_pedidoId = p.id;
		
		-- Comprobar que el pedido esta asociado a un empleado
		IF v_antiguoEmpleadoId IS NULL THEN
			ROLLBACK;
			SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'El pedido no tiene gestor';
		END IF;
		
		-- Iniciar transacción
		START TRANSACTION;
		
		-- Asignar nuevo empleado al pedido
	   UPDATE pedidos p
	   SET v_antiguoEmpleadoId = p_nuevoEmpleadoId
	   WHERE p.id = p_pedidoId;
	   
	   -- Reducir precio unitario de las lineasPedido del pedido en un 20%
	   UPDATE lineaspedido lp
	   SET lp.precio = lp.precio * 0.8
	   WHERE lp.pedidoId = p_pedidoId;
		
	-- Confirmar transacción
	COMMIT;
	
END //

DELIMITER ;