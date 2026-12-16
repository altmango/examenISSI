-- 3) Procedimiento
DELIMITER //

CREATE PROCEDURE nuevo_producto_regalo(
    IN p_nombre VARCHAR(255),
    IN p_descripcion VARCHAR(255),
    IN p_precio DECIMAL(10,2),
    IN p_tipoProductoId INT,
    IN p_esParaRegalo BOOLEAN
)
BEGIN
	-- Declaramos variables para el cliente mas antiguo
	DECLARE clienteMasAntiguoId INT;
	DECLARE clienteMasAntiguoDireccion VARCHAR(255);
	DECLARE clienteMasAntiguoCodigoPostal VARCHAR(10);
	
	-- Variable para guardar el id del nuevo producto
	DECLARE v_nuevoProductoId INT;
	
	-- Verificar que si el producto es para regalo, no puede costar mas de 50€
	IF p_esParaRegalo AND p_precio > 50 THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'No se permite crear un producto para regalo de más de 50€';
	END IF;
	
	-- Iniciar transacción
	START TRANSACTION;
	
	-- Insertamos el nuevo producto
	INSERT INTO Productos (nombre, descripcion, precio, tipoProductoId)
	VALUES (p_nombre, p_descripcion, p_precio, p_tipoProductoId);
	
	SET v_nuevoProductoId = LAST_INSERT_ID(); -- Guardamos el id del producto en una variable 
	
	-- Si es para regalo hay que crear un pedido para el cliente más antiguo
	IF p_esParaRegalo THEN
		SELECT 
			id INTO clienteMasAntiguoId,
		   direccionEnvio INTO clienteMasAntiguoDireccion,
			codigoPostal INTO clienteMasAntiguoCodigoPostal
		FROM Clientes
		ORDER BY id ASC -- Ordenar todos los clientes por id de menor a mayor (ascendentemente)
		LIMIT 1; -- Cogemos el primero (el que tenga el id más pequeño, será el mas antiguo)
	
		-- Insertamos el pedido para el cliente más antiguo
		-- Al hacer esto, el método LAST_INSERT_ID() va a devolver el id del nuevo pedido
		INSERT INTO Pedidos (fechaRealizacion, direccionEntrega, clienteId, comentarios)
		VALUES (CURDATE(), clienteMasAntiguoDireccion, clienteMasAntiguoId, 'Pedido de regalo');
	
		-- Insertamos la linea de pedido para el pedido del cliente mas antiguo
		-- LAST_INSERT_ID() = ID del Pedido (recién creado arriba)
		-- v_nuevoProductoId = ID del Producto (guardado previamente)
		INSERT INTO LineasPedido (pedidoId, productoId, unidades, precio)
		VALUES (LAST_INSERT_ID(), v_nuevoProductoId, 1, 0);
		
	END IF;
	
	-- Confirmar transacción
	COMMIT;
END //
		
DELIMITER ;