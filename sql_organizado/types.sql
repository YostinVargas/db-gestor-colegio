-- Archivo generado automáticamente: types.sql
-- Fuente original: DEV-FINAL-2025-GESTIONCTP.sql

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_ASISTENCIA_OBJ" AS OBJECT 
( /* TODO enter attribute and method declarations here */ 
    id_estudiante_seccion NUMBER,
    id_tipo_asistencia    NUMBER
)
/

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_ASISTENCIA_TAB" 
AS TABLE OF T_ASISTENCIA_OBJ ;
/

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_CONFLICTO_TAB" 
AS TABLE OF NUMBER
/

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_ID_DIVISION_TAB" 
AS TABLE OF VARCHAR2(20);
/

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_ID_SECCION_TAB" 
AS TABLE OF NUMBER;
/

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_LECCION_OBJ" AS OBJECT ( /* TODO enter attribute and method declarations here */
        id_horario          NUMBER,
        id_bloque_horario   NUMBER,
        id_profesor_materia NUMBER,
        id_division         VARCHAR2(20),
        id_dia_semana       NUMBER
)
/

CREATE OR REPLACE EDITIONABLE TYPE "DEV_FINAL"."T_LECCION_TAB" 
AS TABLE OF T_LECCION_OBJ;
/

