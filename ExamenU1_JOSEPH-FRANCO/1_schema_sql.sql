CREATE TABLE IF NOT EXISTS Categorias (-- Esquema SQL para la abla categorias
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL
);

-- Insertar las 3 categorias
INSERT INTO Categorias (id_categoria, nombre_categoria) VALUES
(1, 'Entradas'),
(2, 'Platos Fuertes'),
(3, 'Bebidas');
