-- Ejercicio 1 - Tablas en 3FN pasadas a SQLite
-- Generado a partir de ejercicio_1_3FN.xlsx
-- Uso: sqlite3 ejercicio_1.db < ejercicio_1.sql

PRAGMA foreign_keys = ON;

-- Borrado en orden inverso para poder re-ejecutar el script
DROP TABLE IF EXISTS prestamo;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS ejemplar;
DROP TABLE IF EXISTS aut_lib;
DROP TABLE IF EXISTS libro;
DROP TABLE IF EXISTS autor;

-- ===================== CREACION DE TABLAS =====================
CREATE TABLE autor (
    id_autor TEXT PRIMARY KEY,
    nombre TEXT,
    edad INTEGER,
    genero TEXT,
    idioma TEXT,
    nacionalidad TEXT
);

CREATE TABLE libro (
    id_libro TEXT PRIMARY KEY,
    editorial TEXT,
    titulo TEXT,
    anio_de_edicion INTEGER,
    isbn TEXT UNIQUE,
    color TEXT
);

CREATE TABLE aut_lib (
    id_aut_lib TEXT PRIMARY KEY,
    id_autor TEXT NOT NULL,
    id_libro TEXT NOT NULL,
    UNIQUE (id_autor, id_libro),
    FOREIGN KEY (id_autor) REFERENCES autor(id_autor),
    FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);

CREATE TABLE ejemplar (
    id_ejemplar TEXT PRIMARY KEY,
    estado TEXT,
    cui TEXT UNIQUE,
    id_libro TEXT NOT NULL,
    FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);

CREATE TABLE usuario (
    id_usuario TEXT PRIMARY KEY,
    nombre TEXT,
    mail TEXT UNIQUE,
    numero TEXT,
    edad INTEGER,
    legajo TEXT UNIQUE
);

CREATE TABLE prestamo (
    id_prestamo TEXT PRIMARY KEY,
    fecha_prevista_devolucion TEXT,
    fecha_de_devolucion TEXT,
    fecha_de_prestamo TEXT,
    costo INTEGER,
    moneda TEXT,
    id_ejemplar TEXT NOT NULL,
    id_usuario TEXT NOT NULL,
    FOREIGN KEY (id_ejemplar) REFERENCES ejemplar(id_ejemplar),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

-- ===================== CARGA DE DATOS =====================
INSERT INTO autor (id_autor, nombre, edad, genero, idioma, nacionalidad) VALUES
    ('A001', 'Jorge Luis Borges', 86, 'Masculino', 'Español', 'Argentina'),
    ('A002', 'Julio Verne', 77, 'Masculino', 'Francés', 'Francia'),
    ('A003', 'Gabriel García Márquez', 87, 'Masculino', 'Español', 'Colombia'),
    ('A004', 'Julio Cortázar', 69, 'Masculino', 'Español', 'Argentina'),
    ('A005', 'Jane Austen', 41, 'Femenino', 'Inglés', 'Reino Unido');

INSERT INTO libro (id_libro, editorial, titulo, anio_de_edicion, isbn, color) VALUES
    ('L001', 'Sudamericana', 'Cien años de soledad', 1967, '9780307474728', 'Amarillo'),
    ('L002', 'Alianza Editorial', 'El Aleph', 1949, '9788420471839', 'Rojo'),
    ('L003', 'Salamandra', 'Harry Potter y la piedra filosofal', 1997, '9788478884452', 'Azul'),
    ('L004', 'Planeta', 'Mafalda 1', 1966, '9789504921344', 'Verde'),
    ('L005', 'Penguin Classics', 'Orgullo y prejuicio', 1813, '9780141439518', 'Rosa');

INSERT INTO aut_lib (id_aut_lib, id_autor, id_libro) VALUES
    ('AL001', 'A001', 'L001'),
    ('AL002', 'A002', 'L002'),
    ('AL003', 'A003', 'L003'),
    ('AL004', 'A004', 'L004'),
    ('AL005', 'A005', 'L005');

INSERT INTO ejemplar (id_ejemplar, estado, cui, id_libro) VALUES
    ('E001', 'Prestado', 'CUI000001', 'L001'),
    ('E002', 'Prestado', 'CUI000002', 'L002'),
    ('E003', 'Disponible', 'CUI000003', 'L003'),
    ('E004', 'En reparación', 'CUI000004', 'L004'),
    ('E005', 'Prestado', 'CUI000005', 'L005');

INSERT INTO usuario (id_usuario, nombre, mail, numero, edad, legajo) VALUES
    ('U001', 'Lucía Fernández', 'lucia.fernandez@example.com', '2615550101', 22, 'LEG001'),
    ('U002', 'Mateo Rodríguez', 'mateo.rodriguez@example.com', '2615550102', 25, 'LEG002'),
    ('U003', 'Sofía Gómez', 'sofia.gomez@example.com', '2615550103', 19, 'LEG003'),
    ('U004', 'Tomás Pérez', 'tomas.perez@example.com', '2615550104', 31, 'LEG004'),
    ('U005', 'Valentina López', 'valentina.lopez@example.com', '2615550105', 27, 'LEG005');

INSERT INTO prestamo (id_prestamo, fecha_prevista_devolucion, fecha_de_devolucion, fecha_de_prestamo, costo, moneda, id_ejemplar, id_usuario) VALUES
    ('P001', '2026-11-20', NULL, '2026-11-06', 0, 'ARS', 'E002', 'U001'),
    ('P002', '2026-11-22', '2026-11-10', '2026-11-01', 0, 'ARS', 'E003', 'U002'),
    ('P003', '2026-11-25', NULL, '2026-11-11', 500, 'ARS', 'E001', 'U003'),
    ('P004', '2026-11-18', '2026-11-08', '2026-11-03', 0, 'ARS', 'E004', 'U004'),
    ('P005', '2026-11-28', NULL, '2026-11-11', 250, 'ARS', 'E005', 'U005');
