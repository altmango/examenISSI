-- 1) Creación tabla
CREATE TABLE Valoraciones (
   id INT PRIMARY KEY AUTO_INCREMENT,
   productoId INT NOT NULL,
   clienteId INT NOT NULL,
   puntuacion INT NOT NULL CHECK (puntuacion BETWEEN 1 AND 5), -- La puntuación es un numero entero entre 1 y 5
   fechaRealizacion DATETIME NOT NULL,
   FOREIGN KEY (productoId) REFERENCES Productos(id)
      ON DELETE CASCADE 
      ON UPDATE CASCADE,
   FOREIGN KEY (clienteId) REFERENCES Clientes(id)
      ON DELETE CASCADE 
      ON UPDATE CASCADE,
   UNIQUE (productoId, clienteId) -- Un cliente no puede valorar mas de una vez el mismo producto
);