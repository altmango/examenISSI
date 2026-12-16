-- Ejercicio 1: crear nueva tabla garantia
CREATE TABLE Garantia (
id INT PRIMARY KEY AUTO_INCREMENT,
productoId INT NOT NULL,
fechaInicio DATE NOT NULL,
fechaFin DATE NOT NULL CHECK (fechaFin > fechaInicio),
esExtendido BOOLEAN NOT NULL,
FOREIGN KEY (productoId) REFERENCES Productos(id)
   ON DELETE CASCADE 
   ON UPDATE CASCADE,
UNIQUE(productoId)
);


	