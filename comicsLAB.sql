 1- Create comic characters table manually
CREATE TABLE personajes_comic (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especie VARCHAR(50),
    frase_favorita VARCHAR(255)
);


INSERT INTO personajes_comic (nombre, especie, frase_favorita) VALUES 
('Spider-Man', 'Humano mutado', 'Un gran poder conlleva una gran responsabilidad'),
('Superman', 'Kryptoniano', 'Es un trabajo para Superman'),
('Wolverine', 'Mutante', 'Soy el mejor en lo que hago'),
('Wonder Woman', 'Amazona', 'Por el poder de la verdad'),
('Batman', 'Humano', 'Yo soy Batman');


UPDATE personajes_comic
SET especie = 'Humano con tecnología'
WHERE nombre = 'Batman';
\

DELETE FROM personajes_comic
WHERE nombre = 'Wolverine';


CREATE TABLE autores_comic (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE,
    alta_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modificacion_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO autores_comic (nombre, apellido, fecha_nacimiento) VALUES
('Stan', 'Lee', '1922-12-28'),
('Jack', 'Kirby', '1917-08-28'),
('Alan', 'Moore', '1953-11-18'),
('Frank', 'Miller', '1957-01-27'),
('Neil', 'Gaiman', '1960-11-10');


CREATE TABLE paises (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_pais VARCHAR(50) NOT NULL,
    capital VARCHAR(50) NOT NULL,
    pib_per_capita DECIMAL(10, 2)
);


INSERT INTO paises (nombre_pais, capital, pib_per_capita) VALUES
('Luxemburgo', 'Luxemburgo', 115873.60),
('Suiza', 'Berna', 86673.30),
('Noruega', 'Oslo', 82244.10),
('Estados Unidos', 'Washington D.C.', 69287.50),
('Singapur', 'Singapur', 66263.70);

UPDATE autores_comic
SET apellido = 'Lee (Stanley Lieber)'
WHERE nombre = 'Stan';


DELETE FROM paises
WHERE nombre_pais = 'Singapur';


UPDATE paises
SET pib_per_capita = NULL
WHERE nombre_pais = 'Suiza';


INSERT INTO personajes_comic (id, nombre, especie, frase_favorita) VALUES
(1, 'Spider-Man', 'Humano mutado', 'Un gran poder conlleva una gran responsabilidad'),
(2, 'Superman', 'Kryptoniano', 'Es un trabajo para Superman'),
(4, 'Wonder Woman', 'Amazona', 'Por el poder de la verdad'),
(5, 'Batman', 'Humano con tecnología', 'Yo soy Batman');


INSERT INTO autores_comic (id, nombre, apellido, fecha_nacimiento, alta_registro, modificacion_registro) VALUES
(1, 'Stan', 'Lee ', '1922-12-28', '2023-07-10 15:30:00', '2023-07-10 15:35:00'),
(2, 'Jack', 'Kirby', '1917-08-28', '2023-07-10 15:30:00', '2023-07-10 15:30:00'),
(3, 'Alan', 'Moore', '1953-11-18', '2023-07-10 15:30:00', '2023-07-10 15:30:00'),
(4, 'Frank', 'Miller', '1957-01-27', '2023-07-10 15:30:00', '2023-07-10 15:30:00'),
(5, 'Neil', 'Gaiman', '1960-11-10', '2023-07-10 15:30:00', '2023-07-10 15:30:00');

INSERT INTO paises (id, nombre_pais, capital, pib_per_capita) VALUES
(1, 'Luxemburgo', 'Luxemburgo', 115873.60),
(2, 'Suiza', 'Berna', NULL),
(3, 'Noruega', 'Oslo', 82244.10),
(4, 'Estados Unidos', 'Washington D.C.', 69287.50);