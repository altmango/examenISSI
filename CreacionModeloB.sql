-- 1) Creación tabla
DROP TABLE IF EXISTS Pagos;
CREATE TABLE Pagos (
	id INT AUTO_INCREMENT PRIMARY KEY,
	pedidoId INT NOT NULL,
	fechaPago DATE NOT NULL,
	cantidadPagada DECIMAL(10,2) CHECK (cantidadPagada >= 0), -- Comprobamos que la cantidad es positiva
	revisado BOOLEAN NOT NULL DEFAULT FALSE, -- Valor por defecto: false (no revisado)
	FOREIGN KEY (pedidoId) REFERENCES pedidos(id),
		ON DELETE CASCADE
		ON UPDATE CASCADE
);
