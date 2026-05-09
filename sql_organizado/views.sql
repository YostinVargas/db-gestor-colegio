-- Archivo generado automáticamente: views.sql
-- Fuente original: DEV-FINAL-2025-GESTIONCTP.sql

CREATE OR REPLACE FORCE EDITIONABLE VIEW "USR_GESTOREST"."VW_ESTUDIANTES_SECCION" ("IDENTIFICACION", "SECCION", "NOMBRE_DIVISION", "ID_SECCION_LECTIVA") AS 
  SELECT e.identificacion, 
    gs.SECCION,
    divi.nombre AS NOMBRE_DIVISION,
    sld.id_seccion_lectiva
FROM TBL_ESTUDIANTE_SECCION esec
INNER JOIN TBL_ESTUDIANTE e ON esec.id_estudiante = e.id_estudiante
INNER JOIN TBL_SECCION_LECTIVA_DIVISION sld 
ON esec.id_seccion_lectiva_division = sld.id_seccion_lectiva_division
INNER JOIN TBL_SECCION_LECTIVA secc ON sld.id_seccion_lectiva = secc.id_seccion_lectiva
INNER JOIN TBL_DIVISION divi ON sld.id_division = divi.id_division
INNER JOIN VW_SECCION_COMPLETA gs ON secc.id_seccion = gs.id_seccion
;

CREATE OR REPLACE FORCE EDITIONABLE VIEW "USR_GESTOREST"."VW_SECCION_COMPLETA" ("ID_SECCION", "SECCION", "GRADO") AS 
  SELECT sec.id_seccion as id_seccion,   g.nombre || '-'|| ns.nombre AS seccion, g.nombre as grado FROM TBL_SECCION sec
INNER JOIN tbl_numero_seccion ns ON sec.id_numero_seccion = ns.id_numero_seccion
INNER JOIN tbl_grado g ON sec.id_grado = g.id_grado
;

