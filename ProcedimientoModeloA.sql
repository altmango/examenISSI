# 3) Procedimietno
DELIMITER //

CREATE OR REPLACE PROCEDURE actualizar_precio_producto (
	-- Parámetros de entrada 
	IN productoId INT,
	IN precioNuevo DECIMAL(10,2)
	)
	
BEGIN 

	-- Declaración de las variables
	DECLARE precioActual DECIMAL(10,2);
	
	-- Comenzamos la transación
	START TRANSACTION;
		
		-- Obtenemos el precio actual y lo guardamos en una variable
		SELECT p.precio INTO precioActual
		FROM productos p
		WHERE id = productoId;
		
		-- Si el producto no existe, lanzar un error
		IF precioActual IS NULL THEN
		   ROLLBACK; -- Revertir cambios antes de salir
		   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Producto no encontrado';
		END IF;
		
		-- Comprobar que el precioNuevo no sea menor al 50% del precio actual 
		IF precioNuevo < precioActual * 0.5 THEN
		   ROLLBACK; -- Revertir cambios antes de salir
		   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se permite rebajar el precio más del 50%';
		END IF;
		
		-- Actualizar el precio del producto
		UPDATE Productos
		SET precio = precioNuevo
		WHERE id = productoId;
		
		-- Actualizar el precio en la linea correspondiente
		UPDATE LineasPedido
		SET precio = nuevoPrecio
		WHERE productoId = productoId
		   AND pedidoId IN (
		      SELECT id
		      FROM Pedidos
		      WHERE fechaEnvio IS NULL
		   );
		   
		-- Confirmar la transacción
		COMMIT;
		
END //
DELIMITER;
		