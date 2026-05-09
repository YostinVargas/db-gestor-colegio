-- Archivo generado automáticamente: procedures_functions.sql
-- Fuente original: DEV-FINAL-2025-GESTIONCTP.sql

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_ASISTENCIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_ASISTENCIA" (
    p_id_asistencia        IN tbl_asistencia.id_asistencia%TYPE,
    p_id_tipo_asistencia   IN tbl_asistencia.id_tipo_asistencia%TYPE,
    p_respuesta            OUT NUMBER
) AS
    v_existente NUMBER;
BEGIN
    -- Verificar si la asistencia existe
    SELECT COUNT(*)
    INTO v_existente
    FROM tbl_asistencia
    WHERE id_asistencia = p_id_asistencia;
    IF v_existente = 0 THEN
        p_respuesta := -1; -- Asistencia no encontrada
        RETURN;
    END IF;
    -- Actualizar el tipo de asistencia
    UPDATE tbl_asistencia
    WHERE id_asistencia = p_id_asistencia;
    p_respuesta := 1; -- Éxito
EXCEPTION
    WHEN OTHERS THEN
        p_respuesta := -2; -- Error inesperado
        ROLLBACK;
        RAISE;
END SP_ACTUALIZAR_ASISTENCIA;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_DIVISION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_DIVISION" (
    p_id_division  IN tbl_division.id_division%TYPE,
    p_nombre         IN tbl_materia.nombre%TYPE,
    p_respuesta      OUT NUMBER
) AS 
BEGIN
UPDATE tbl_division
        nombre = p_nombre
    WHERE
        id_division = p_id_division;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END SP_ACTUALIZAR_DIVISION;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_ESTUDIANTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_ESTUDIANTE" (
    p_id_estudiante  IN tbl_estudiante.id_estudiante%TYPE,
    p_identificacion IN tbl_estudiante.identificacion%TYPE,
    p_nombre         IN tbl_estudiante.nombre%TYPE,
    p_apellido      IN tbl_estudiante.apellido%TYPE,
    p_correo         IN tbl_estudiante.correo%TYPE,
    p_telefono       IN tbl_estudiante.telefono%TYPE,
    p_estado         IN tbl_estudiante.estado%TYPE,
    p_respuesta      OUT NUMBER
) AS
BEGIN
    UPDATE tbl_estudiante
        identificacion = p_identificacion,
        nombre = p_nombre,
        apellido = p_apellido,
        correo = p_correo,
        telefono = p_telefono,
        estado = p_estado
    WHERE
        id_estudiante = p_id_estudiante;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_actualizar_estudiante;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_ESTUDIANTE_SECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_ESTUDIANTE_SECCION" (
    p_id_estudiante               IN tbl_estudiante.id_estudiante%TYPE,
    p_id_seccion_lectiva_division IN tbl_seccion_lectiva_division.id_seccion_lectiva_division%TYPE,
    p_respuesta                   OUT NUMBER
)
AS
    v_id_actual tbl_estudiante_seccion.id_seccion_lectiva_division%TYPE;
BEGIN
    -- Verificar si ya existe relación
    SELECT id_seccion_lectiva_division
    INTO v_id_actual
    FROM tbl_estudiante_seccion
    WHERE id_estudiante = p_id_estudiante
    FETCH FIRST 1 ROWS ONLY;
    -- Si existe, comparar la sección
    IF v_id_actual != p_id_seccion_lectiva_division THEN
        UPDATE tbl_estudiante_seccion
        WHERE id_estudiante = p_id_estudiante;
        p_respuesta := 2; -- Cambio de sección
    ELSE
        p_respuesta := 1; -- Ya estaba en la misma sección, no hizo falta cambio
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        -- No tenía sección, se inserta
        INSERT INTO tbl_estudiante_seccion (
            id_estudiante,
            id_seccion_lectiva_division
        ) VALUES (
            p_id_estudiante,
            p_id_seccion_lectiva_division
        );
        p_respuesta := 1;
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_actualizar_estudiante_seccion;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_MATERIA" (
    p_id_materia  IN tbl_materia.id_materia%TYPE,
    p_nombre         IN tbl_materia.nombre%TYPE,
    p_detalle      IN tbl_materia.detalle%TYPE,
    p_minimo_leccion IN tbl_materia.minimo_leccion%TYPE,
    p_estado         IN tbl_materia.estado%TYPE,
    p_respuesta      OUT NUMBER
) AS
BEGIN
    UPDATE tbl_materia
        nombre = p_nombre,
        detalle = p_detalle,
        estado = p_estado,
        minimo_leccion = p_minimo_leccion
    WHERE
        id_materia = p_id_materia;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_actualizar_materia;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_PROFESOR
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_PROFESOR" (
    p_id_profesor  IN tbl_profesor.id_profesor%TYPE,
    p_identificacion IN tbl_profesor.identificacion%TYPE,
    p_nombre         IN tbl_profesor.nombre%TYPE,
    p_apellido      IN tbl_profesor.apellido%TYPE,
    p_correo         IN tbl_profesor.correo%TYPE,
    p_telefono       IN tbl_profesor.telefono%TYPE,
    p_estado         IN tbl_profesor.estado%TYPE,
    p_respuesta      OUT NUMBER
) AS
BEGIN
    UPDATE tbl_profesor
        identificacion = p_identificacion,
        nombre = p_nombre,
        apellido = p_apellido,
        correo = p_correo,
        telefono = p_telefono,
        estado = p_estado
    WHERE
        id_profesor = p_id_profesor;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_actualizar_profesor;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_PROFESOR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_PROFESOR_MATERIA" (
    p_id_profesor IN tbl_profesor.id_profesor%TYPE,
    p_id_materia IN tbl_materia.id_materia%TYPE,
    p_respuesta          OUT NUMBER
) AS 
    v_count number;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM tbl_profesor_materia 
    WHERE id_profesor = p_id_profesor;
    IF v_count > 0 THEN
        -- Actualizamos relación
        UPDATE tbl_profesor_materia
            id_profesor = p_id_profesor,
            id_materia = p_id_materia
        WHERE id_profesor = p_id_profesor;
    ELSE
        -- Insertamos relación
        INSERT INTO tbl_profesor_materia (
            id_profesor,
            id_materia
        ) VALUES (
            p_id_profesor,
            p_id_materia
        );
    END IF;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END SP_ACTUALIZAR_PROFESOR_MATERIA;
/

--------------------------------------------------------
--  DDL for Procedure SP_ACTUALIZAR_REPORTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_ACTUALIZAR_REPORTE" (
    p_id_reporte   IN tbl_reporte.id_reporte%TYPE,
    p_id_leccion   IN tbl_reporte.id_leccion%TYPE,
    p_fecha        IN tbl_reporte.fecha%TYPE,
    p_respuesta    OUT NUMBER
) AS
    v_existente NUMBER;
BEGIN
    -- Verificar que el reporte exista
    SELECT COUNT(*)
    INTO v_existente
    FROM tbl_reporte
    WHERE id_reporte = p_id_reporte;
    IF v_existente = 0 THEN
        p_respuesta := -1; -- Reporte no encontrado
        RETURN;
    END IF;
    -- Realizar la actualización
    UPDATE tbl_reporte
        id_leccion = p_id_leccion,
        fecha = p_fecha
    WHERE id_reporte = p_id_reporte;
    p_respuesta := 1; -- Éxito
EXCEPTION
    WHEN OTHERS THEN
        p_respuesta := -2; -- Error inesperado
        ROLLBACK;
        RAISE;
END SP_ACTUALIZAR_REPORTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_ASISTENCIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_ASISTENCIA" ( 
    p_id_asistencia IN tbl_asistencia.id_asistencia%TYPE,
    p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
 OPEN p_respuesta FOR
 SELECT 
     e.identificacion AS identificacion,
     e.apellido AS nombre_completo,
     ta.nombre AS tipo_asistencia,
     r.fecha,
     vw.seccion,
     m.nombre AS materia,
     p.nombre || ' ' || p.apellido AS profesor,
     TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque_horario,
     ds.nombre AS dia_semana
   FROM tbl_asistencia a
   JOIN tbl_estudiante_seccion esec ON a.id_estudiante_seccion = esec.id_estudiante_seccion
   JOIN tbl_estudiante e ON esec.id_estudiante = e.id_estudiante
   JOIN tbl_reporte r ON a.id_reporte = r.id_reporte
   JOIN tbl_leccion l ON r.id_leccion = l.id_leccion
   JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
   JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
   JOIN tbl_materia m ON pm.id_materia = m.id_materia
   JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
   JOIN tbl_dia_semana ds ON l.id_dia_semana = ds.id_dia_semana
   JOIN tbl_tipo_asistencia ta ON a.id_tipo_asistencia = ta.id_tipo_asistencia
   JOIN vw_estudiantes_seccion vw ON e.identificacion = vw.identificacion
   WHERE a.id_asistencia = p_id_asistencia;
END SP_CONSULTAR_ASISTENCIA;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_DIVISION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_DIVISION" (
    p_id_division IN tbl_division.id_division%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR SELECT * FROM tbl_division
    WHERE id_division = p_id_division;
END sp_consultar_division;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_DIVISIONES_SECCION_LECTIVA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_DIVISIONES_SECCION_LECTIVA" 
(
  p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
  OPEN p_respuesta FOR 
     SELECT div.id_seccion_lectiva_division,
            di.id_division,
            di.nombre
     FROM tbl_seccion_lectiva_division div
     JOIN tbl_division di ON div.id_division = di.id_division
     WHERE div.id_seccion_lectiva = p_id_seccion_lectiva;
END SP_CONSULTAR_DIVISIONES_SECCION_LECTIVA;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_ESTUDIANTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_ESTUDIANTE" 
(
  p_id_estudiante IN tbl_estudiante.id_estudiante%TYPE,
  p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT 
     e.identificacion,
     e.nombre,
     e.apellido,
     e.correo,
     e.telefono,
     e.estado
   FROM tbl_estudiante e
   WHERE e.id_estudiante = p_id_estudiante;
END SP_CONSULTAR_ESTUDIANTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_HORARIO
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_HORARIO" 
(
  p_id_horario IN tbl_horario.id_horario%TYPE,
  p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
 OPEN p_respuesta FOR 
 SELECT 
    TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque,
    MAX(CASE WHEN ds.id_dia_semana = 1 THEN m.nombre || ' - ' || p.nombre END) AS lunes,
    MAX(CASE WHEN ds.id_dia_semana = 2 THEN m.nombre || ' - ' || p.nombre END) AS martes,
    MAX(CASE WHEN ds.id_dia_semana = 3 THEN m.nombre || ' - ' || p.nombre END) AS miercoles,
    MAX(CASE WHEN ds.id_dia_semana = 4 THEN m.nombre || ' - ' || p.nombre END) AS jueves,
    MAX(CASE WHEN ds.id_dia_semana = 5 THEN m.nombre || ' - ' || p.nombre END) AS viernes
FROM tbl_leccion l
JOIN tbl_horario h ON l.id_horario = h.id_horario
JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
JOIN tbl_materia m ON pm.id_materia = m.id_materia
JOIN tbl_dia_semana ds ON l.id_dia_semana = ds.id_dia_semana
JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
WHERE h.id_seccion_lectiva = sl.id_seccion_lectiva AND h.id_horario = p_id_horario
GROUP BY bh.hora_inicio, bh.hora_fin
ORDER BY bh.hora_inicio;
END SP_CONSULTAR_HORARIO;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_HORARIO_POR_SECCION_LECTIVA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_HORARIO_POR_SECCION_LECTIVA" 
(
  p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
  p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
 OPEN p_respuesta FOR 
 SELECT 
    TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque,
    MAX(CASE WHEN ds.id_dia_semana = 1 THEN m.nombre || ' - ' || p.nombre END) AS lunes,
    MAX(CASE WHEN ds.id_dia_semana = 2 THEN m.nombre || ' - ' || p.nombre END) AS martes,
    MAX(CASE WHEN ds.id_dia_semana = 3 THEN m.nombre || ' - ' || p.nombre END) AS miercoles,
    MAX(CASE WHEN ds.id_dia_semana = 4 THEN m.nombre || ' - ' || p.nombre END) AS jueves,
    MAX(CASE WHEN ds.id_dia_semana = 5 THEN m.nombre || ' - ' || p.nombre END) AS viernes
FROM tbl_leccion l
JOIN tbl_horario h ON l.id_horario = h.id_horario
JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
JOIN tbl_materia m ON pm.id_materia = m.id_materia
JOIN tbl_dia_semana ds ON l.id_dia_semana = ds.id_dia_semana
JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
WHERE h.id_seccion_lectiva = p_id_seccion_lectiva
GROUP BY bh.hora_inicio, bh.hora_fin
ORDER BY bh.hora_inicio;
END SP_CONSULTAR_HORARIO_POR_SECCION_LECTIVA;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_LECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_LECCION" (
    p_id_leccion IN tbl_leccion.id_leccion%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR
    SELECT
        l.id_leccion,
        l.id_profesor_materia,
        -- Datos del profesor
        p.id_profesor,
        p.nombre AS nombre_profesor,
        p.apellido AS apellido_profesor,
        -- Datos de la materia
        m.id_materia,
        m.nombre AS nombre_materia,
        l.id_bloque_horario,
        l.id_dia_semana,
         TO_CHAR(hora_inicio, 'HH:MI AM') || ' - ' || TO_CHAR(hora_fin, 'HH:MI AM') AS bloque_horario,
        -- Sección lectiva
        sl.id_seccion_lectiva,
        sl.año as anio,
        -- Nombre completo de sección desde vista
        vsc.seccion AS nombre_seccion
    FROM tbl_leccion l
    JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
    JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
    JOIN tbl_materia m ON pm.id_materia = m.id_materia
    JOIN tbl_horario h ON l.id_horario = h.id_horario
    JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
    JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
    JOIN tbl_dia_semana di ON l.id_dia_semana = di.id_dia_semana
    JOIN vw_seccion_completa vsc ON sl.id_seccion = vsc.id_seccion
    WHERE l.id_leccion = p_id_leccion;
END sp_consultar_leccion;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_MATERIA" (
    p_id_materia IN tbl_materia.id_materia%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR SELECT * FROM tbl_materia
    WHERE id_materia = p_id_materia;
END sp_consultar_materia;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_PROFESOR
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_PROFESOR" 
(
  p_id_profesor IN tbl_profesor.id_profesor%TYPE,
  p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
   OPEN p_respuesta FOR 
   SELECT 
     identificacion,
     nombre,
     apellido,
     correo,
     telefono,
     estado
   FROM tbl_profesor
   WHERE id_profesor = p_id_profesor;
END SP_CONSULTAR_PROFESOR;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_PROFESOR_POR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_PROFESOR_POR_MATERIA" (
    p_id_materia IN tbl_materia.id_materia%TYPE,
    p_resultado  OUT SYS_REFCURSOR
) AS
BEGIN
   OPEN p_resultado FOR
   SELECT 
       pm.id_profesor_materia,
       p.id_profesor,
       p.nombre || ' ' || p.apellido AS nombre_profesor,
       p.identificacion,
       p.correo,
       p.telefono,
       p.estado
   FROM tbl_profesor_materia pm
   INNER JOIN tbl_profesor p 
       ON pm.id_profesor = p.id_profesor
   WHERE pm.id_materia = p_id_materia;
END SP_CONSULTAR_PROFESOR_POR_MATERIA;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_REPORTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_REPORTE" (
    p_id_reporte IN tbl_reporte.id_reporte%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR
    SELECT 
        r.id_reporte,
        r.fecha,
        p.nombre || ' ' || p.apellido AS profesor,
        m.nombre AS materia,
        TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque_horario,
        ds.nombre AS dia_semana,
        sec.seccion || '(' || sl.año || ')' AS seccion_lectiva,
        e.nombre || ' ' || e.apellido AS estudiante,
        d.nombre AS division,
        ta.nombre AS tipo_asistencia
    FROM tbl_reporte r
    JOIN tbl_leccion l ON r.id_leccion = l.id_leccion
    JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
    JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
    JOIN tbl_materia m ON pm.id_materia = m.id_materia
    JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
    JOIN tbl_dia_semana ds ON l.id_dia_semana = ds.id_dia_semana
    JOIN tbl_horario h ON l.id_horario = h.id_horario
    JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
    JOIN vw_seccion_completa sec ON sec.id_seccion = sl.id_seccion
    -- Nuevas tablas
    JOIN tbl_asistencia a ON a.id_reporte = r.id_reporte
    JOIN tbl_estudiante_seccion es ON es.id_estudiante_seccion = a.id_estudiante_seccion
    JOIN TBL_SECCION_LECTIVA_DIVISION sld 
    ON es.id_seccion_lectiva_division = sld.id_seccion_lectiva_division
    JOIN tbl_estudiante e ON e.id_estudiante = es.id_estudiante
    JOIN tbl_division d ON d.id_division = sld.id_division
    JOIN tbl_tipo_asistencia ta ON ta.id_tipo_asistencia = a.id_tipo_asistencia
    WHERE r.id_reporte = p_id_reporte;
END SP_CONSULTAR_REPORTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_CONSULTAR_SECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_CONSULTAR_SECCION" (
    p_id_seccion IN tbl_seccion.id_seccion%TYPE,
    p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
  OPEN p_respuesta FOR
    SELECT ssc.seccion
    FROM vw_seccion_completa ssc
    WHERE ssc.id_seccion = p_id_seccion
    UNION ALL
    SELECT NULL
    FROM DUAL
    WHERE NOT EXISTS (
      SELECT 1 FROM vw_seccion_completa WHERE id_seccion = p_id_seccion
    );
END SP_CONSULTAR_SECCION;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_DIVISION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_DIVISION" (
    p_nombre         IN tbl_division.nombre%TYPE,
    p_respuesta      OUT NUMBER
) AS
BEGIN
    INSERT INTO tbl_division ( nombre ) 
    VALUES ( p_nombre );
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_guardar_division;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_ESTUDIANTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_ESTUDIANTE" (
    p_identificacion     IN tbl_estudiante.identificacion%TYPE,
    p_nombre             IN tbl_estudiante.nombre%TYPE,
    p_apellido           IN tbl_estudiante.apellido%TYPE,
    p_correo             IN tbl_estudiante.correo%TYPE,
    p_telefono           IN tbl_estudiante.telefono%TYPE,
    p_estado             IN tbl_estudiante.estado%TYPE,
    p_respuesta          OUT NUMBER
) AS
    v_id_estudiante tbl_estudiante.id_estudiante%TYPE;
BEGIN
    -- Verificamos si el estudiante existe
    v_id_estudiante := fn_existe_estudiante(p_identificacion);
    IF v_id_estudiante IS NULL THEN
        -- Insertar estudiante
        INSERT INTO tbl_estudiante (
            identificacion,
            nombre,
            apellido,
            correo,
            telefono,
            estado
        ) VALUES (
            p_identificacion,
            p_nombre,
            p_apellido,
            p_correo,
            p_telefono,
            p_estado
        )
        RETURNING id_estudiante INTO v_id_estudiante;
    ELSE
        -- Actualizar estudiante
        UPDATE tbl_estudiante
            identificacion = p_identificacion,
            nombre = p_nombre,
            apellido = p_apellido,
            correo = p_correo,
            telefono = p_telefono,
            estado = p_estado
        WHERE id_estudiante = v_id_estudiante;
    END IF;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_guardar_estudiante;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_HORARIO
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_HORARIO" (
    p_id_seccion_lectiva IN  tbl_horario.id_seccion_lectiva%TYPE,
    p_id_horario         OUT tbl_horario.id_horario%TYPE,
    p_respuesta          OUT NUMBER
) AS
BEGIN
    -- Intentar obtener id_horario si ya existe
    BEGIN
        SELECT id_horario
        INTO p_id_horario
        FROM tbl_horario
        WHERE id_seccion_lectiva = p_id_seccion_lectiva
        FETCH FIRST 1 ROWS ONLY;
        -- Ya existía
        p_respuesta := 2;
        RETURN;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            NULL; -- No existía, se insertará
    END;
    -- Insertar nuevo horario y devolver id generado
    INSERT INTO tbl_horario (id_seccion_lectiva)
    VALUES (p_id_seccion_lectiva)
    RETURNING id_horario INTO p_id_horario;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
        p_id_horario := NULL;
END SP_GUARDAR_HORARIO;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_LECCIONES_HORARIO
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_LECCIONES_HORARIO" (
    p_lecciones  IN  T_LECCION_TAB,
    p_conflictos OUT T_CONFLICTO_TAB,
    p_respuesta  OUT NUMBER
) AS
    v_id_leccion tbl_leccion.id_leccion%TYPE;
    v_tiene_uk   BOOLEAN := FALSE;
BEGIN
    -- Inicializa el arreglo de conflictos
    p_conflictos := T_CONFLICTO_TAB();
    FOR i IN 1 .. p_lecciones.COUNT LOOP
        BEGIN
            -- Intentar buscar si ya existe la lección
            SELECT id_leccion
            INTO v_id_leccion
            FROM tbl_leccion
            WHERE id_horario = p_lecciones(i).id_horario
              AND id_bloque_horario = p_lecciones(i).id_bloque_horario
              AND id_dia_semana = p_lecciones(i).id_dia_semana
              AND id_profesor_materia = p_lecciones(i).id_profesor_materia;
            -- Si ya existe la lección, añadir a conflictos por UK
            p_conflictos.EXTEND;
            p_conflictos(p_conflictos.COUNT) := i;
            v_tiene_uk := TRUE;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                BEGIN
                    -- Intentar insertar la lección
                    INSERT INTO tbl_leccion (
                        id_horario,
                        id_bloque_horario,
                        id_profesor_materia,
                        id_dia_semana
                    ) VALUES (
                        p_lecciones(i).id_horario,
                        p_lecciones(i).id_bloque_horario,
                        p_lecciones(i).id_profesor_materia,
                        p_lecciones(i).id_dia_semana
                    )
                    RETURNING id_leccion INTO v_id_leccion;
                    -- Insertar relación con división
                    INSERT INTO tbl_leccion_division (
                        id_leccion,
                        id_division
                    ) VALUES (
                        v_id_leccion,
                        p_lecciones(i).id_division
                    );
                EXCEPTION
                    WHEN DUP_VAL_ON_INDEX THEN
                        -- Conflicto por UK en inserción
                        IF SQLERRM LIKE '%TBL_LECCION_UK1%' THEN
                            p_conflictos.EXTEND;
                            p_conflictos(p_conflictos.COUNT) := i;
                            v_tiene_uk := TRUE;
                        ELSE
                            NULL; -- Ignorar conflictos no-UK
                        END IF;
                END;
        END;
    END LOOP;
    -- Si hubo alguna violación de UK
    IF v_tiene_uk THEN
        p_respuesta := 3;
    ELSE
        p_respuesta := 1;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END SP_GUARDAR_LECCIONES_HORARIO;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_MATERIA" (
    p_nombre         IN tbl_materia.nombre%TYPE,
    p_detalle      IN tbl_materia.detalle%TYPE,
    p_estado         IN tbl_materia.estado%TYPE,
    p_respuesta      OUT NUMBER
) AS
BEGIN
    INSERT INTO tbl_materia (
        nombre,
        detalle,
        estado
    ) VALUES ( 
               p_nombre,
               p_detalle,
               p_estado );
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_guardar_materia;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_PROFESOR
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_PROFESOR" (
    p_identificacion IN tbl_profesor.identificacion%TYPE,
    p_nombre         IN tbl_profesor.nombre%TYPE,
    p_apellido      IN tbl_profesor.apellido%TYPE,
    p_correo         IN tbl_profesor.correo%TYPE,
    p_telefono       IN tbl_profesor.telefono%TYPE,
    p_estado         IN tbl_profesor.estado%TYPE,
    p_respuesta      OUT NUMBER
) AS
    v_id_profesor tbl_profesor.id_profesor%type;
BEGIN
    v_id_profesor := fn_existe_profesor(p_identificacion);
    IF v_id_profesor IS NULL THEN
        INSERT INTO tbl_profesor (
            identificacion,
            nombre,
            apellido,
            correo,
            telefono,
            estado
        ) VALUES (
                   p_identificacion,
                   p_nombre,
                   p_apellido,
                   p_correo,
                   p_telefono,
                   p_estado
        )
        RETURNING id_profesor INTO v_id_profesor;
    ELSE 
        UPDATE tbl_profesor
            identificacion = p_identificacion,
            nombre = p_nombre,
            apellido = p_apellido,
            correo = p_correo,
            telefono = p_telefono,
            estado = p_estado
        WHERE id_profesor = v_id_profesor;
    END IF;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_guardar_profesor;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_PROFESOR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_PROFESOR_MATERIA" (
    p_id_profesor   IN tbl_profesor.id_profesor%TYPE,
    p_id_materia    IN tbl_materia.id_materia%TYPE,
    p_respuesta     OUT NUMBER
) AS
    v_count NUMBER;
BEGIN
    -- Verificar si ya existe la relación
    SELECT COUNT(*) INTO v_count
    FROM tbl_profesor_materia
    WHERE id_profesor = p_id_profesor
      AND id_materia = p_id_materia;
    IF v_count > 0 THEN
        -- Ya existe la relación
        p_respuesta := 2;
    ELSE
        -- Insertar nueva relación
        INSERT INTO tbl_profesor_materia (
            id_profesor,
            id_materia
        ) VALUES (
            p_id_profesor,
            p_id_materia
        );
        p_respuesta := 1;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        p_respuesta := -1;
        ROLLBACK;
END SP_GUARDAR_PROFESOR_MATERIA;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_REPORTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_REPORTE" (
    p_id_leccion          IN tbl_leccion.id_leccion%TYPE,
    p_fecha               IN tbl_reporte.fecha%TYPE,
    p_lote_asistencias    IN T_ASISTENCIA_TAB,  -- tipo tabla de registros con id_estudiante_seccion, id_tipo_asistencia
    p_respuesta           OUT NUMBER
) AS
    v_id_reporte tbl_reporte.id_reporte%TYPE;
BEGIN
    -- Insertar el encabezado del reporte
    INSERT INTO tbl_reporte (
        id_leccion,
        fecha
    ) VALUES (
        p_id_leccion,
        p_fecha
    )
    RETURNING id_reporte INTO v_id_reporte;
    -- Insertar cada asistencia relacionada
    FOR i IN 1 .. p_lote_asistencias.COUNT LOOP
        INSERT INTO tbl_asistencia (
            id_estudiante_seccion,
            id_tipo_asistencia,
            id_reporte
        ) VALUES (
            p_lote_asistencias(i).id_estudiante_seccion,
            p_lote_asistencias(i).id_tipo_asistencia,
            v_id_reporte
        );
    END LOOP;
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        p_respuesta := -1;
        ROLLBACK;
        RAISE;
END SP_GUARDAR_REPORTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_SECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_SECCION" (
    p_id_numero_seccion IN tbl_seccion.id_numero_seccion%TYPE,
    p_id_grado          IN tbl_seccion.id_grado%TYPE,
    p_respuesta         OUT NUMBER
) AS
    v_id_seccion tbl_seccion.id_seccion%TYPE;
BEGIN
    -- Buscar si ya existe la sección con esa combinación
    SELECT id_seccion
    INTO v_id_seccion
    FROM tbl_seccion
    WHERE id_numero_seccion = p_id_numero_seccion
      AND id_grado = p_id_grado;
    -- Si existe, actualizamos (si hubiera más campos que actualizar)
    -- Aquí no actualizamos nada, ya que no hay más atributos en la tabla
    p_respuesta := 2; -- Ya existía
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        -- Insertar nueva sección
        INSERT INTO tbl_seccion (
            id_numero_seccion,
            id_grado
        ) VALUES (
            p_id_numero_seccion,
            p_id_grado
        );
        p_respuesta := 1; -- Insertado nuevo
    WHEN OTHERS THEN
        p_respuesta := -1; -- Error
END SP_GUARDAR_SECCION;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_SECCIONES_LECTIVAS
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_SECCIONES_LECTIVAS" (
    p_anio      IN tbl_seccion_lectiva.año%TYPE,
    p_secciones IN t_id_seccion_tab,
    p_respuesta OUT NUMBER
) AS
    v_divisiones         t_id_division_tab; -- Grupo de divisiones por su id 
    v_id_seccion_lectiva tbl_seccion_lectiva.id_seccion_lectiva%TYPE;
BEGIN
    -- Obtener todas las divisiones en la colección
    SELECT id_division
    BULK COLLECT INTO v_divisiones
    FROM tbl_division;
    -- Recorrer las secciones que se desean insertar
    FOR i IN 1 .. p_secciones.COUNT LOOP
        BEGIN
            -- Insertar la nueva sección lectiva
            INSERT INTO tbl_seccion_lectiva (id_seccion, año)
            VALUES (p_secciones(i), p_anio)
            RETURNING id_seccion_lectiva INTO v_id_seccion_lectiva;
            -- Insertar todas las divisiones para la sección recién creada
            FOR j IN 1 .. v_divisiones.COUNT LOOP
                INSERT INTO tbl_seccion_lectiva_division (id_seccion_lectiva, id_division)
                VALUES (v_id_seccion_lectiva, v_divisiones(j));
            END LOOP;
        EXCEPTION
            WHEN dup_val_on_index THEN
                NULL; -- Si ya existe, continuar
            WHEN OTHERS THEN
                p_respuesta := -1;
                RETURN;
        END;
    END LOOP;
    p_respuesta := 1;
END;
/

--------------------------------------------------------
--  DDL for Procedure SP_GUARDAR_TIPO_ASISTENCIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_GUARDAR_TIPO_ASISTENCIA" (
    p_nombre    IN tbl_tipo_asistencia.nombre%TYPE,
    p_respuesta OUT NUMBER
) AS
BEGIN
    INSERT INTO tbl_tipo_asistencia ( nombre ) VALUES ( p_nombre );
    p_respuesta := 1;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_respuesta := -1;
END sp_guardar_tipo_asistencia;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_ASISTENCIA_POR_REPORTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_ASISTENCIA_POR_REPORTE" (
    p_id_reporte IN tbl_reporte.id_reporte%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
) AS
BEGIN
   OPEN p_respuesta FOR
   SELECT 
     a.id_asistencia,
     e.identificacion AS identificacion,
     e.apellido AS nombre_completo,
     ta.nombre AS tipo_asistencia
   FROM tbl_asistencia a
   JOIN tbl_estudiante_seccion esec ON a.id_estudiante_seccion = esec.id_estudiante_seccion
   JOIN tbl_estudiante e ON esec.id_estudiante = e.id_estudiante
   JOIN tbl_reporte r ON a.id_reporte = r.id_reporte
   JOIN tbl_leccion l ON r.id_leccion = l.id_leccion
   JOIN tbl_tipo_asistencia ta ON a.id_tipo_asistencia = ta.id_tipo_asistencia
   WHERE r.id_reporte = p_id_reporte;
END SP_LISTAR_ASISTENCIA_POR_REPORTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_BLOQUE_HORARIO
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_BLOQUE_HORARIO" (
  p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT 
     id_bloque_horario,
     TO_CHAR(hora_inicio, 'HH:MI AM') || ' - ' || TO_CHAR(hora_fin, 'HH:MI AM') AS bloque_horario
   FROM tbl_bloque_horario
   ORDER BY id_bloque_horario;
END SP_LISTAR_BLOQUE_HORARIO;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_DIA_SEMANA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_DIA_SEMANA" (
    p_respuesta OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR
    SELECT id_dia_semana, nombre
    FROM tbl_dia_semana
    ORDER BY id_dia_semana;
END sp_listar_dia_semana;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_DIVISION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_DIVISION" 
(
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT * FROM tbl_division ORDER BY nombre;
END SP_LISTAR_division;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_ESTUDIANTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_ESTUDIANTE" 
(
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT 
     e.id_estudiante,
     e.identificacion,
     e.nombre,
     e.apellido,
     e.correo,
     e.telefono,
     e.estado
   FROM TBL_ESTUDIANTE e
   ORDER BY e.nombre;
END SP_LISTAR_ESTUDIANTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_ESTUDIANTE_POR_SECCION_LECTIVA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_ESTUDIANTE_POR_SECCION_LECTIVA" 
(
  p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT 
     e.id_estudiante,
     e.identificacion,
     esec.id_estudiante_seccion,
     e.nombre,
     e.apellido,
     e.correo,
     e.telefono,
     es.SECCION,
     es.NOMBRE_DIVISION,
     e.estado
   FROM TBL_ESTUDIANTE e
   JOIN tbl_estudiante_seccion esec ON e.id_estudiante = esec.id_estudiante
   JOIN VW_ESTUDIANTES_SECCION es ON e.identificacion = es.identificacion 
   WHERE es.id_seccion_lectiva = p_id_seccion_lectiva;
END SP_LISTAR_ESTUDIANTE_POR_SECCION_LECTIVA;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_GRADO
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_GRADO" (
 p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
  OPEN p_respuesta FOR
  SELECT id_grado, nombre FROM tbl_grado;
END SP_LISTAR_GRADO;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_HORARIO
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_HORARIO" (
    p_respuesta OUT SYS_REFCURSOR
)
AS
BEGIN
    OPEN p_respuesta FOR
    SELECT 
        h.id_horario,
        ssc.seccion AS seccion_lectiva,
        TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque,
        MAX(CASE WHEN ds.id_dia_semana = 1 THEN m.nombre || ' - ' || p.nombre END) AS lunes,
        MAX(CASE WHEN ds.id_dia_semana = 2 THEN m.nombre || ' - ' || p.nombre END) AS martes,
        MAX(CASE WHEN ds.id_dia_semana = 3 THEN m.nombre || ' - ' || p.nombre END) AS miercoles,
        MAX(CASE WHEN ds.id_dia_semana = 4 THEN m.nombre || ' - ' || p.nombre END) AS jueves,
        MAX(CASE WHEN ds.id_dia_semana = 5 THEN m.nombre || ' - ' || p.nombre END) AS viernes
    FROM tbl_leccion l
    JOIN tbl_horario h ON l.id_horario = h.id_horario
    JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
    JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
    JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
    JOIN tbl_materia m ON pm.id_materia = m.id_materia
    JOIN tbl_dia_semana ds ON l.id_dia_semana = ds.id_dia_semana
    JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
    JOIN VW_SECCION_COMPLETA ssc ON ssc.id_seccion = sl.id_seccion
    GROUP BY h.id_horario, ssc.seccion, bh.hora_inicio, bh.hora_fin
    ORDER BY h.id_horario, bh.hora_inicio;
END SP_LISTAR_HORARIO;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_LECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_LECCION" (
    p_respuesta OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR
        SELECT
            l.id_leccion,
            l.id_dia_semana,
            l.id_bloque_horario,
            dm.nombre AS dia,
            sl.id_seccion_lectiva,
            ssc.seccion AS seccion_lectiva,
            p.nombre || ' ' || p.apellido AS profesor,
            m.nombre AS materia,
            h.id_horario,
            LISTAGG(d.nombre, ', ') WITHIN GROUP (ORDER BY d.nombre) AS divisiones,
            TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque_horario
        FROM tbl_leccion l
        JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
        JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
        JOIN tbl_materia m ON pm.id_materia = m.id_materia
        JOIN tbl_horario h ON l.id_horario = h.id_horario
        JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
        JOIN tbl_leccion_division ld ON l.id_leccion = ld.id_leccion
        JOIN tbl_division d ON ld.id_division = d.id_division
        JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
        JOIN tbl_dia_semana dm ON l.id_dia_semana = dm.id_dia_semana
        JOIN VW_SECCION_COMPLETA ssc ON ssc.id_seccion = sl.id_seccion
        GROUP BY 
            l.id_leccion,
            l.id_dia_semana,
            l.id_bloque_horario,
            dm.nombre,
            sl.id_seccion_lectiva,
            ssc.seccion,
            p.nombre,
            p.apellido,
            m.nombre,
            h.id_horario,
            bh.hora_inicio,
            bh.hora_fin;
END;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_LECCION_POR_PROFESOR
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_LECCION_POR_PROFESOR" (
    p_id_profesor IN tbl_profesor.id_profesor%TYPE,
    p_respuesta OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR
     SELECT
        l.id_leccion,
        dm.nombre AS dia,
        ssc.seccion AS seccion_lectiva,
        p.nombre || ' ' || p.apellido AS profesor,
        m.nombre AS materia,
        h.id_horario AS horario,
        LISTAGG(d.nombre, ', ') WITHIN GROUP (ORDER BY d.nombre) AS divisiones,
        TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque_horario
    FROM tbl_leccion l
    JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
    JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
    JOIN tbl_materia m ON pm.id_materia = m.id_materia
    JOIN tbl_horario h ON l.id_horario = h.id_horario
    JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
     JOIN tbl_leccion_division ld ON l.id_leccion = ld.id_leccion
        JOIN tbl_division d ON ld.id_division = d.id_division
    JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
    JOIN tbl_dia_semana dm ON l.id_dia_semana = dm.id_dia_semana
    JOIN VW_SECCION_COMPLETA ssc ON ssc.id_seccion = sl.id_seccion
    WHERE p.id_profesor = p_id_profesor;
END SP_LISTAR_LECCION_POR_PROFESOR;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_MATERIA" 
(
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT * FROM tbl_materia ORDER BY nombre;
END SP_LISTAR_materia;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_NUMERO_SECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_NUMERO_SECCION" (
 p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
  OPEN p_respuesta FOR
  SELECT id_numero_seccion, nombre FROM tbl_numero_seccion;
END SP_LISTAR_NUMERO_SECCION;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_PROFESOR
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_PROFESOR" 
(
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
   OPEN p_respuesta FOR
    SELECT 
     id_profesor,
     identificacion,
     nombre,
     apellido,
     correo,
     telefono,
     estado
   FROM tbl_profesor 
   Order by nombre;
END SP_LISTAR_PROFESOR;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_PROFESOR_MATERIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_PROFESOR_MATERIA" (
    p_resultado OUT SYS_REFCURSOR
) AS
BEGIN
   OPEN p_resultado FOR
   SELECT 
       pm.id_profesor_materia,
       p.id_profesor,
       p.nombre || ' ' || p.apellido AS nombre_profesor,
       m.id_materia,
       m.nombre AS nombre_materia
   FROM tbl_profesor_materia pm
   INNER JOIN tbl_profesor p 
       ON pm.id_profesor = p.id_profesor
   INNER JOIN tbl_materia m 
       ON pm.id_materia = m.id_materia
   ORDER BY nombre_profesor, nombre_materia;
END SP_LISTAR_PROFESOR_MATERIA;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_REPORTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_REPORTE" (
    p_respuesta  OUT SYS_REFCURSOR
) AS
BEGIN
   OPEN p_respuesta FOR
   SELECT 
     r.id_reporte,
     r.fecha,
     p.nombre || ' ' || p.apellido AS profesor,
     m.nombre AS materia,
     TO_CHAR(bh.hora_inicio, 'HH24:MI') || ' - ' || TO_CHAR(bh.hora_fin, 'HH24:MI') AS bloque_horario,
     ds.nombre AS dia_semana,
      sec.seccion || '(' || sl.año || ')' AS seccion_lectiva
   FROM tbl_reporte r
   JOIN tbl_leccion l ON r.id_leccion = l.id_leccion
   JOIN tbl_profesor_materia pm ON l.id_profesor_materia = pm.id_profesor_materia
   JOIN tbl_profesor p ON pm.id_profesor = p.id_profesor
   JOIN tbl_materia m ON pm.id_materia = m.id_materia
   JOIN tbl_bloque_horario bh ON l.id_bloque_horario = bh.id_bloque_horario
   JOIN tbl_dia_semana ds ON l.id_dia_semana = ds.id_dia_semana
   JOIN tbl_horario h ON l.id_horario = h.id_horario
   JOIN tbl_seccion_lectiva sl ON h.id_seccion_lectiva = sl.id_seccion_lectiva
   JOIN vw_seccion_completa sec ON sec.id_seccion = sl.id_seccion;
END SP_LISTAR_REPORTE;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_SECCION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_SECCION" (
    p_respuesta OUT SYS_REFCURSOR
) AS 
BEGIN
  OPEN p_respuesta FOR
  SELECT id_seccion, seccion, grado FROM vw_seccion_completa ORDER BY seccion;
END SP_LISTAR_SECCION;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_SECCION_LECTIVA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_SECCION_LECTIVA" (
    p_respuesta OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_respuesta FOR
    SELECT
        sl.id_seccion_lectiva,
        sl.año as anio,
        sl.id_seccion,
        vsc.seccion || '(' || sl.año || ')' AS nombre_seccion
    FROM tbl_seccion_lectiva sl
    JOIN vw_seccion_completa vsc ON sl.id_seccion = vsc.id_seccion
    ORDER BY sl.año DESC, vsc.seccion;
END sp_listar_seccion_lectiva;
/

--------------------------------------------------------
--  DDL for Procedure SP_LISTAR_TIPO_ASISTENCIA
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PROCEDURE "USR_GESTOREST"."SP_LISTAR_TIPO_ASISTENCIA" 
(
  p_respuesta OUT SYS_REFCURSOR 
) AS 
BEGIN
   OPEN p_respuesta FOR
   SELECT * FROM tbl_tipo_asistencia ORDER BY nombre;
END SP_LISTAR_TIPO_Asistencia;
/

--------------------------------------------------------
--  DDL for Function FN_EXISTE_ESTUDIANTE
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE FUNCTION "USR_GESTOREST"."FN_EXISTE_ESTUDIANTE" (
    p_identificacion IN tbl_estudiante.identificacion%TYPE
) RETURN tbl_estudiante.id_estudiante%TYPE IS
    v_id_estudiante tbl_estudiante.id_estudiante%TYPE;
BEGIN
    SELECT id_estudiante
    INTO v_id_estudiante
    FROM tbl_estudiante
    WHERE identificacion = p_identificacion;
    RETURN v_id_estudiante;
EXCEPTION
    WHEN no_data_found THEN
        RETURN NULL;
END fn_existe_estudiante;
/

--------------------------------------------------------
--  DDL for Function FN_EXISTE_PROFESOR
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE FUNCTION "USR_GESTOREST"."FN_EXISTE_PROFESOR" (
    p_identificacion IN tbl_profesor.identificacion%TYPE
) RETURN tbl_profesor.id_profesor%TYPE IS
    v_id_profesor tbl_profesor.id_profesor%TYPE;
BEGIN
    SELECT id_profesor
    INTO v_id_profesor
    FROM tbl_profesor
    WHERE identificacion = p_identificacion;
    RETURN v_id_profesor;
EXCEPTION
    WHEN no_data_found THEN
        RETURN NULL;
END fn_existe_PROFESOR;
/

