# Proyecto de Gestión Escolar Oracle

Este repositorio contiene los scripts SQL para crear la base de datos y la lógica del sistema de gestión de colegios.

## Estructura de la base de datos

Los archivos SQL están organizados por tipo de objeto dentro de `sql_organizado/`.

### 1. Tipos
- `types.sql`
- Define tipos de datos compuestos y colecciones de Oracle (`TYPE`, `EDITIONABLE TYPE`).
- Ejemplos: objetos de asistencia, tablas de IDs, colecciones de filas.

### 2. Tablas
- `tablas.sql`
- Contiene la definición de las tablas principales del sistema escolar.
- Ejemplos de tablas:
  - `TBL_ASISTENCIA`
  - `TBL_ESTUDIANTE`
  - `TBL_PROFESOR`
  - `TBL_SECCION`
  - `TBL_REPORTE`
  - `TBL_HORARIO`
  - `TBL_DIVISION`

### 3. Secuencias
- `sequences.sql`
- Define las secuencias que generan claves únicas para los registros.
- Ejemplo: `SEQ_DIVISION_ID`.

### 4. Constraints
- `constraints.sql`
- Incluye las restricciones de integridad referencial, claves primarias y foráneas.
- Garantiza consistencia entre tablas como estudiantes, secciones, materias y asistencias.

### 5. Índices
- `indexes.sql`
- Contiene índices para mejorar el rendimiento de consultas frecuentes sobre columnas clave.

### 6. Vistas
- `views.sql`
- Define vistas que exponen información consolidada del sistema.
- Ejemplos: vistas de estudiantes por sección y sección completa.

### 7. Paquetes y lógica PL/SQL
- `packages.sql`
- Contiene paquetes PL/SQL que agrupan tipos, constantes y procedimientos compartidos.

### 8. Procedimientos y funciones
- `procedures_functions.sql`
- Contiene procedimientos almacenados y funciones de negocio.
- Ejemplos de operaciones:
  - Actualizar asistencia
  - Actualizar estudiante
  - Consultar divisiones
  - Guardar reportes
  - Listar información de profesores, materias y horarios

### 9. Triggers
- `triggers.sql`
- Define triggers de base de datos que validan reglas de negocio.
- Ejemplos:
  - Validar límite de registros en `TBL_DIVISION`
  - Generar IDs automáticos

### 10. Datos iniciales y otros scripts
- `inserts.sql`
- `otros.sql`
- Incluye datos de prueba, sentencias auxiliares y elementos que no encajan en los objetos anteriores.

## Instalación en cascada

El archivo `install_all_master.sql` es el menú principal de ejecución. Debe lanzarse desde SQL*Plus con la conexión adecuada.

```sql
sqlplus usuario/clave@servicio @install_all_master.sql
```

Esto ejecuta la secuencia ordenada de creación de objetos y garantiza que los tipos y tablas existan antes de aplicar dependencias.

## Dominio del sistema

El proyecto está orientado a la gestión de colegios, con soporte para:

- Gestión de estudiantes
- Gestión de profesores
- Asistencia escolar
- Secciones y divisiones
- Horarios y materias
- Reportes académicos
- Operaciones respaldadas por PL/SQL para insertar, actualizar y consultar datos

## Notas de despliegue

- Ejecutar en la raíz del proyecto para que el instalador maestro encuentre los archivos relativos.
- Verificar los parámetros de conexión de SQL*Plus antes de ejecutar.
- El orden de carga importa: primero tipos y tablas, luego secuencias, constraints, índices, vistas, paquetes, procedimientos, triggers e inserts.
