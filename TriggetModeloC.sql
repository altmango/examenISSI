DELIMITER //

CREATE TRIGGER p_limitar_unidades_mensuales_de_productos_fisicos
BEFORE INSERT ON LineasPedido
FOR EACH ROW
BEGIN
   DECLARE v_unidadesVendidas INT DEFAULT 0;
   DECLARE v_tipo VARCHAR(20);

   -- Obtener el tipo del producto que se va a insertar
   SELECT tp.nombre INTO v_tipo 
   FROM tiposproducto tp
   JOIN productos p ON p.tipoProductoId = tp.id
   WHERE p.id = NEW.p.id;

   IF v_tipo = 'Físico' THEN
   
      -- Si es de tipo fisico, obtenemos la suma de unidades vendidas en el mes actual para productos físicos
      SELECT SUM(lp.unidades) INTO v_unidadesVendidas
      FROM LineasPedido lp
      JOIN Pedidos pe ON pe.id = lp.pedidoId 
      JOIN Productos p ON lp.producto_id = p.id
      JOIN tiposproducto tp ON tp.id = p.tipoProductoId
      WHERE tp.nombre = 'Físico'
         AND MONTH(pe.fechaRealizacion) = MONTH(CURDATE())
         AND YEAR(pe.fechaRealizacion) = YEAR(CURDATE());

      -- Si las unidades ya vendidas este mes + las nuevas de la nueva lineaPedido supera los 1000: Error!!
      IF (v_unidadesVendidas + NEW.LineasPedido.unidades) > 1000 THEN
         SIGNAL SQLSTATE '45000'
         SET MESSAGE_TEXT = 'No se pueden vender más de 1000 unidades mensuales de productos físicos.';
      END IF;
   END IF;
    
END //

DELIMITER ;