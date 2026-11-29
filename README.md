# BASE DE DATOS — Ejercicio 1: Sistema de Gestión para una Biblioteca Universitaria

Trabajo práctico de Base de Datos (Universidad Champagnat). Este repositorio contiene todo el desarrollo del ejercicio 1: modelo entidad-relación, modelo relacional y normalización (1FN, 2FN y 3FN).

## Consigna


#### Contexto


Una biblioteca universitaria necesita informatizar el préstamo de ejemplares bibliográficos a su comunidad académica. Actualmente llevan un registro manual en libros de actas que genera duplicidad de datos, demoras en la localización de material y dificultad para controlar las devoluciones a tiempo.


#### Consigna


Diseñar el modelo entidad-relación que permita registrar los libros, los ejemplares físicos disponibles, los usuarios de la biblioteca (alumnos y docentes) y los préstamos realizados, teniendo en cuenta las siguientes reglas de negocio:

Un libro se identifica por su ISBN y puede tener múltiples ejemplares físicos, cada uno con un código de inventario único y un estado de conservación (Nuevo, Bueno, Deteriorado).

De cada libro se requiere conocer su título, año de edición y la editorial que lo publica. Un libro puede estar escrito por uno o varios autores, y un autor puede haber escrito varios libros.

Los usuarios se clasifican en alumnos y docentes, registrando su número de legajo, nombre, correo institucional y teléfono.

Un usuario puede realizar múltiples préstamos a lo largo del tiempo, pero cada préstamo pertenece exactamente a un usuario.

En un préstamo se pueden retirar uno o varios ejemplares físicos. Cada ejemplar registrado en un préstamo debe almacenar la fecha de préstamo, la fecha prevista de devolución y la fecha real de devolución.


#### Desarrollo requerido


Identificar y clasificar las entidades del dominio (fuertes y débiles si las hubiera) indicando los atributos que las componen.

Definir las claves primarias (PK) para cada entidad y justificar la elección de las mismas.

Determinar las relaciones (asociaciones) entre las entidades, especificando las cardinalidades (1:1, 1:N, N:M) y participaciones (total o parcial).

Resolver adecuadamente la relación de muchos a muchos (N:M) identificando la entidad asociativa resultante con sus respectivos atributos propios.

## Estructura del repositorio

```
BASE_DE_DATOS_Ejercicio_1/
├── README.md
├── modelo-er/
│   ├── ejercicio_1.drawio        # diagrama editable (draw.io)
│   └── ejercicio_1.png           # exportación del diagrama
├── modelo-relacional/
│   ├── ejercicio_1_MR.xlsx               # modelo relacional
│   └── ejercicio_1_con_datos.xlsx        # modelo relacional con datos de ejemplo
├── normalizacion/
│   ├── ejercicio_1_1FN.xlsx
│   ├── ejercicio_1_2FN.xlsx
│   └── ejercicio_1_3FN.xlsx
└── sqlite/
    ├── ejercicio_1.sql             # script: creación de tablas + carga de datos
    └── ejercicio_1.db              # base SQLite ya creada y cargada
```

## Modelo entidad-relación

![Modelo entidad-relación del ejercicio 1](modelo-er/ejercicio_1.png)

Archivo editable: [`modelo-er/ejercicio_1.drawio`](modelo-er/ejercicio_1.drawio).

## Modelo relacional

Tablas del modelo relacional original, antes de normalizar (`(PK)` clave primaria, `(FK)` clave foránea, `(UNIQUE)` valor único):

- **AUTOR**: `Id_Autor(PK)`, `Nombre`, `edad`, `genero`, `idioma`, `nacionalidad`
- **LIBRO**: `Id_Libro(PK)`, `editorial`, `titulo`, `anio de edicion`, `ISBN (UNIQUE)`, `color`
- **AUT-LIB**: `Id_Aut-lib(PK)`, `Id_Autor(FK, PK)`, `Id_Libro(FK,PK)`
- **EJEMPLAR**: `Id_Ejemplar(PK)`, `estado`, `C.U.I. (UNIQUE)`, `ID_Libro(FK)`
- **PRESTAMO**: `Id_prestamo(PK)`, `fecha prevista devolucion`, `fecha de devolucion`, `fecha de prestamo`, `costo`, `moneda`, `id_ejemplar(FK)`, `Id_usuario(FK)`
- **USUARIO**: `Id_Usuario(PK)`, `nombre`, `mail(UNIQUE)`, `numero`, `edad`, `Legajo(UNIQUE)`

Archivos: [`ejercicio_1_MR.xlsx`](modelo-relacional/ejercicio_1_MR.xlsx) y [`ejercicio_1_con_datos.xlsx`](modelo-relacional/ejercicio_1_con_datos.xlsx).

## Lógica relacional

Cada entidad se convierte en una tabla con su clave primaria. Las relaciones se representan así:

- **1:N / N:1**: la clave primaria del lado "uno" se copia como clave foránea (FK) en la tabla del lado "muchos".
- **1:1**: igual que 1:N, pero la FK lleva restricción UNIQUE.
- **N:M**: se crea una tabla intermedia cuyas FK forman una clave compuesta, junto con una clave propia que se identifica por esa combinación.

Relaciones del modelo final (3FN):

- `AUTOR` ↔ `LIBRO`: relación **N:M**, resuelta con la tabla intermedia `AUT-LIB` (sus FK forman la clave compuesta única).
- `EJEMPLAR` → `LIBRO`: **N:1** (FK `id_libro` en `EJEMPLAR`).
- `PRESTAMO` → `EJEMPLAR`: **N:1** (FK `id_ejemplar` en `PRESTAMO`).
- `PRESTAMO` → `USUARIO`: **N:1** (FK `id_usuario` en `PRESTAMO`).

## Normalización

Los cambios se muestran etapa por etapa; cada etapa parte del resultado de la anterior.

### Primera forma normal (1FN)

Sin cambios respecto de la etapa anterior: el modelo ya cumplía esta forma normal.

### Segunda forma normal (2FN)

Sin cambios respecto de la etapa anterior: el modelo ya cumplía esta forma normal.

### Tercera forma normal (3FN)

Sin cambios respecto de la etapa anterior: el modelo ya cumplía esta forma normal.

#### Modelo final en 3FN

- **AUTOR**: `Id_Autor(PK)`, `Nombre`, `edad`, `genero`, `idioma`, `nacionalidad`
- **LIBRO**: `Id_Libro(PK)`, `editorial`, `titulo`, `anio de edicion`, `ISBN (UNIQUE)`, `color`
- **AUT-LIB**: `Id_Aut-lib(PK)`, `Id_Autor(FK, PK)`, `Id_Libro(FK,PK)`
- **EJEMPLAR**: `Id_Ejemplar(PK)`, `estado`, `C.U.I. (UNIQUE)`, `ID_Libro(FK)`
- **PRESTAMO**: `Id_prestamo(PK)`, `fecha prevista devolucion`, `fecha de devolucion`, `fecha de prestamo`, `costo`, `moneda`, `id_ejemplar(FK)`, `Id_usuario(FK)`
- **USUARIO**: `Id_Usuario(PK)`, `nombre`, `mail(UNIQUE)`, `numero`, `edad`, `Legajo(UNIQUE)`

Archivos: [`ejercicio_1_1FN.xlsx`](normalizacion/ejercicio_1_1FN.xlsx), [`ejercicio_1_2FN.xlsx`](normalizacion/ejercicio_1_2FN.xlsx), [`ejercicio_1_3FN.xlsx`](normalizacion/ejercicio_1_3FN.xlsx).

## Implementación en SQLite

El modelo final en 3FN está implementado en SQLite en la carpeta [`sqlite/`](sqlite/):

- [`ejercicio_1.sql`](sqlite/ejercicio_1.sql): script con la creación de las tablas (`CREATE TABLE` con claves primarias, foráneas y restricciones `UNIQUE`) y la carga de los datos de ejemplo (`INSERT`).
- [`ejercicio_1.db`](sqlite/ejercicio_1.db): la base ya creada y cargada, lista para abrir con [DB Browser for SQLite](https://sqlitebrowser.org/).

### Cómo ejecutarlo

Desde la consola de SQLite, parado en la carpeta `sqlite/`:

```
sqlite3 ejercicio_1.db < ejercicio_1.sql
```

O en DB Browser for SQLite: crear una base nueva, ir a la pestaña "Ejecutar SQL", pegar el contenido de `ejercicio_1.sql` y ejecutarlo. El script se puede correr varias veces, porque primero borra las tablas (`DROP TABLE IF EXISTS`) y las vuelve a crear.

### Cómo se pasó el modelo a SQL

| En el modelo 3FN | En SQLite |
|---|---|
| `Id_xxx(PK)` | `id_xxx TEXT PRIMARY KEY` |
| `(FK)` | `FOREIGN KEY (...) REFERENCES tabla(id_tabla)` y `NOT NULL` (salvo las marcadas como opcionales) |
| `(UNIQUE)` | restricción `UNIQUE` en la columna |
| `(UK1)` | `UNIQUE (col1, col2)`: la combinación de columnas no se puede repetir |
| Tabla intermedia con `(FK, PK)` | se mantiene su id propio como clave primaria y se agrega `UNIQUE (fk1, fk2)` para que no se repita la misma combinación |

- Los nombres de tablas y columnas están en minúscula, sin tildes y con `_` en lugar de espacios o guiones.
- Las fechas se guardan como texto en formato `AAAA-MM-DD` (o `AAAA-MM-DD HH:MM` si llevan hora), que es el formato que usan las funciones de fecha de SQLite.
- El script activa `PRAGMA foreign_keys = ON;`, porque SQLite solo controla las claves foráneas si está activado.

### Tablas creadas

| Tabla | Filas cargadas |
|---|---|
| `autor` | 5 |
| `libro` | 5 |
| `aut_lib` | 5 |
| `ejemplar` | 5 |
| `usuario` | 5 |
| `prestamo` | 5 |
