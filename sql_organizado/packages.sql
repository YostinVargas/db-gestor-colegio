-- Archivo generado automáticamente: packages.sql
-- Fuente original: DEV-FINAL-2025-GESTIONCTP.sql

--------------------------------------------------------
--  DDL for Package OPERACIONES
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PACKAGE "USR_GESTOREST"."OPERACIONES" AS 
  /* TODO enter package declarations (types, exceptions, methods etc) here */
PROCEDURE sp_op_actualizar_asistencia (
    p_id_asistencia      IN tbl_asistencia.id_asistencia%TYPE,
    p_id_tipo_asistencia IN tbl_asistencia.id_tipo_asistencia%TYPE,
    p_respuesta          OUT NUMBER
);
PROCEDURE sp_op_actualizar_division (
    p_id_division  IN tbl_division.id_division%TYPE,
    p_nombre         IN tbl_materia.nombre%TYPE,
    p_respuesta      OUT NUMBER
);
PROCEDURE sp_op_actualizar_estudiante (
    p_id_estudiante  IN tbl_estudiante.id_estudiante%TYPE,
    p_identificacion IN tbl_estudiante.identificacion%TYPE,
    p_nombre         IN tbl_estudiante.nombre%TYPE,
    p_apellido       IN tbl_estudiante.apellido%TYPE,
    p_correo         IN tbl_estudiante.correo%TYPE,
    p_telefono       IN tbl_estudiante.telefono%TYPE,
    p_estado         IN tbl_estudiante.estado%TYPE,
    p_respuesta      OUT NUMBER
);
    PROCEDURE sp_op_actualizar_estudiante_seccion (
        p_id_estudiante      IN tbl_estudiante_seccion.id_estudiante%TYPE,
        p_id_seccion_lectiva_division IN tbl_estudiante_seccion.id_seccion_lectiva_division%TYPE,
        p_respuesta          OUT NUMBER
    );
    PROCEDURE sp_op_actualizar_materia (
        p_id_materia IN tbl_materia.id_materia%TYPE,
        p_nombre     IN tbl_materia.nombre%TYPE,
        p_detalle    IN tbl_materia.detalle%TYPE,
        p_minimo_leccion IN tbl_materia.minimo_leccion%TYPE,
        p_estado     IN tbl_materia.estado%TYPE,
        p_respuesta  OUT NUMBER
    );
    PROCEDURE sp_op_actualizar_profesor (
        p_id_profesor    IN tbl_profesor.id_profesor%TYPE,
        p_identificacion IN tbl_profesor.identificacion%TYPE,
        p_nombre         IN tbl_profesor.nombre%TYPE,
        p_apellido       IN tbl_profesor.apellido%TYPE,
        p_correo         IN tbl_profesor.correo%TYPE,
        p_telefono       IN tbl_profesor.telefono%TYPE,
        p_estado         IN tbl_profesor.estado%TYPE,
        p_respuesta      OUT NUMBER
    );
    PROCEDURE sp_op_actualizar_profesor_materia (
        p_id_profesor IN tbl_profesor.id_profesor%TYPE,
        p_id_materia  IN tbl_materia.id_materia%TYPE,
        p_respuesta   OUT NUMBER
    );
    PROCEDURE sp_op_actualizar_reporte (
        p_id_reporte   IN tbl_reporte.id_reporte%TYPE,
        p_id_leccion   IN tbl_reporte.id_leccion%TYPE,
        p_fecha        IN tbl_reporte.fecha%TYPE,
        p_respuesta    OUT NUMBER
    );
    PROCEDURE sp_op_consultar_asistencia (
        p_id_asistencia IN tbl_asistencia.id_asistencia%TYPE,
        p_respuesta     OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_division (
        p_id_division IN tbl_division.id_division%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_divisiones_seccion_lectiva (
        p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
        p_respuesta OUT SYS_REFCURSOR 
    );
    PROCEDURE sp_op_consultar_estudiante (
        p_id_estudiante IN tbl_estudiante.id_estudiante%TYPE,
        p_respuesta      OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_horario (
        p_id_horario IN tbl_horario.id_horario%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    );
     PROCEDURE sp_op_consultar_horario_por_seccion_lectiva (
        p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_leccion (
        p_id_leccion IN tbl_leccion.id_leccion%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_materia (
        p_id_materia IN tbl_materia.id_materia%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_profesor (
        p_id_profesor IN tbl_profesor.id_profesor%TYPE,
        p_respuesta      OUT SYS_REFCURSOR
    );
     PROCEDURE sp_op_consultar_profesor_por_materia (
        p_id_materia IN tbl_materia.id_materia%TYPE,
        p_respuesta      OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_reporte (
        p_id_reporte IN tbl_reporte.id_reporte%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_consultar_seccion (
        p_id_seccion IN tbl_seccion.id_seccion%TYPE,
        p_respuesta      OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_guardar_division (
        p_nombre         IN tbl_division.nombre%TYPE,
        p_respuesta      OUT NUMBER
    );
    PROCEDURE sp_op_guardar_estudiante (
        p_identificacion IN tbl_estudiante.identificacion%TYPE,
        p_nombre         IN tbl_estudiante.nombre%TYPE,
        p_apellido       IN tbl_estudiante.apellido%TYPE,
        p_correo         IN tbl_estudiante.correo%TYPE,
        p_telefono       IN tbl_estudiante.telefono%TYPE,
        p_estado         IN tbl_estudiante.estado%TYPE,
        p_respuesta      OUT NUMBER
    );
    PROCEDURE sp_op_guardar_horario(
    p_id_seccion_lectiva IN tbl_horario.id_seccion_lectiva%TYPE,
    p_id_horario         OUT tbl_horario.id_horario%TYPE,
    p_respuesta          OUT NUMBER
    );
    PROCEDURE sp_op_guardar_lecciones_horario (
        p_lecciones IN T_LECCION_TAB,
        p_conflictos OUT T_CONFLICTO_TAB,
        p_respuesta       OUT NUMBER
    );
    PROCEDURE sp_op_guardar_materia (
        p_nombre    IN tbl_materia.nombre%TYPE,
        p_detalle   IN tbl_materia.detalle%TYPE,
        p_estado    IN tbl_materia.estado%TYPE,
        p_respuesta OUT NUMBER
    );
    PROCEDURE sp_op_guardar_profesor (
        p_identificacion IN tbl_profesor.identificacion%TYPE,
        p_nombre         IN tbl_profesor.nombre%TYPE,
        p_apellido       IN tbl_profesor.apellido%TYPE,
        p_correo         IN tbl_profesor.correo%TYPE,
        p_telefono       IN tbl_profesor.telefono%TYPE,
        p_estado         IN tbl_profesor.estado%TYPE,
        p_respuesta      OUT NUMBER
    );
    PROCEDURE sp_op_guardar_profesor_materia (
        p_id_profesor   IN tbl_profesor.id_profesor%TYPE,
        p_id_materia    IN tbl_materia.id_materia%TYPE,
        p_respuesta     OUT NUMBER
    );
    PROCEDURE sp_op_guardar_reporte (
        p_id_leccion          IN tbl_leccion.id_leccion%TYPE,
        p_fecha                 IN tbl_reporte.fecha%TYPE,
        p_lote_asistencias      IN T_ASISTENCIA_TAB,
        p_respuesta      OUT NUMBER
    );
    PROCEDURE sp_op_guardar_seccion (
        p_id_numero_seccion IN tbl_seccion.id_numero_seccion%TYPE,
        p_id_grado          IN tbl_seccion.id_grado%TYPE,
        p_respuesta         OUT NUMBER
    );
    PROCEDURE sp_op_guardar_secciones_lectivas (
        p_anio IN tbl_seccion_lectiva.año%TYPE,
        p_secciones IN T_ID_SECCION_TAB,
        p_respuesta OUT NUMBER
    );
    PROCEDURE sp_op_guardar_tipo_asistencia (
        p_nombre    IN tbl_tipo_asistencia.nombre%TYPE,
        p_respuesta OUT NUMBER
    );
    PROCEDURE sp_op_listar_asistencia_por_reporte (
        p_id_reporte IN tbl_reporte.id_reporte%TYPE,
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_bloque_horario (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_dia_semana (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_division (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_estudiante (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_estudiante_por_seccion_lectiva (
        p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
        p_respuesta OUT SYS_REFCURSOR 
    );
     PROCEDURE sp_op_listar_grado (
        p_respuesta OUT SYS_REFCURSOR 
    );
    PROCEDURE sp_op_listar_horario (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_leccion (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_leccion_por_profesor(
        p_id_profesor IN tbl_profesor.id_profesor%TYPE,
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_materia (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_numero_seccion(
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_profesor (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_reporte (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_seccion (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_seccion_lectiva (
        p_respuesta OUT SYS_REFCURSOR
    );
    PROCEDURE sp_op_listar_tipo_asistencia (
        p_respuesta OUT SYS_REFCURSOR
    );
END operaciones;
/

--------------------------------------------------------
--  DDL for Package Body OPERACIONES
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE PACKAGE BODY "USR_GESTOREST"."OPERACIONES" AS
PROCEDURE sp_op_actualizar_asistencia (
    p_id_asistencia      IN tbl_asistencia.id_asistencia%TYPE,
    p_id_tipo_asistencia IN tbl_asistencia.id_tipo_asistencia%TYPE,
    p_respuesta          OUT NUMBER
) AS
BEGIN
    sp_actualizar_asistencia(p_id_asistencia,p_id_tipo_asistencia,p_respuesta);
END;
PROCEDURE sp_op_actualizar_division (
    p_id_division  IN tbl_division.id_division%TYPE,
    p_nombre         IN tbl_materia.nombre%TYPE,
    p_respuesta      OUT NUMBER
) AS
BEGIN
    sp_actualizar_division(p_id_division, p_nombre, p_respuesta);
END;
  PROCEDURE sp_op_actualizar_estudiante (
    p_id_estudiante  IN tbl_estudiante.id_estudiante%TYPE,
    p_identificacion IN tbl_estudiante.identificacion%TYPE,
    p_nombre         IN tbl_estudiante.nombre%TYPE,
    p_apellido       IN tbl_estudiante.apellido%TYPE,
    p_correo         IN tbl_estudiante.correo%TYPE,
    p_telefono       IN tbl_estudiante.telefono%TYPE,
    p_estado         IN tbl_estudiante.estado%TYPE,
    p_respuesta      OUT NUMBER
  ) AS
  BEGIN
    sp_actualizar_estudiante(p_id_estudiante, p_identificacion, p_nombre, p_apellido, p_correo, p_telefono, p_estado, p_respuesta);
  END;
  PROCEDURE sp_op_actualizar_estudiante_seccion (
        p_id_estudiante      IN tbl_estudiante_seccion.id_estudiante%TYPE,
        p_id_seccion_lectiva_division IN tbl_estudiante_seccion.id_seccion_lectiva_division%TYPE,
        p_respuesta          OUT NUMBER
    ) AS 
    BEGIN
     sp_actualizar_estudiante_seccion(p_id_estudiante,p_id_seccion_lectiva_division,p_respuesta);
    END;
  PROCEDURE sp_op_actualizar_materia (
    p_id_materia IN tbl_materia.id_materia%TYPE,
    p_nombre     IN tbl_materia.nombre%TYPE,
    p_detalle    IN tbl_materia.detalle%TYPE,
    p_minimo_leccion IN tbl_materia.minimo_leccion%TYPE,
    p_estado     IN tbl_materia.estado%TYPE,
    p_respuesta  OUT NUMBER
  ) AS
  BEGIN
    sp_actualizar_materia(p_id_materia, p_nombre, p_detalle,p_minimo_leccion, p_estado, p_respuesta);
  END;
  PROCEDURE sp_op_actualizar_profesor (
    p_id_profesor    IN tbl_profesor.id_profesor%TYPE,
    p_identificacion IN tbl_profesor.identificacion%TYPE,
    p_nombre         IN tbl_profesor.nombre%TYPE,
    p_apellido       IN tbl_profesor.apellido%TYPE,
    p_correo         IN tbl_profesor.correo%TYPE,
    p_telefono       IN tbl_profesor.telefono%TYPE,
    p_estado         IN tbl_profesor.estado%TYPE,
    p_respuesta      OUT NUMBER
  ) AS
  BEGIN
    sp_actualizar_profesor(p_id_profesor, p_identificacion, p_nombre, p_apellido, p_correo, p_telefono, p_estado, p_respuesta);
  END;
  PROCEDURE sp_op_actualizar_profesor_materia (
        p_id_profesor IN tbl_profesor.id_profesor%TYPE,
        p_id_materia  IN tbl_materia.id_materia%TYPE,
        p_respuesta   OUT NUMBER
    ) AS
    BEGIN
      sp_actualizar_profesor_materia(p_id_profesor, p_id_materia, p_respuesta);  
    END;
    PROCEDURE sp_op_actualizar_reporte (
        p_id_reporte   IN tbl_reporte.id_reporte%TYPE,
        p_id_leccion   IN tbl_reporte.id_leccion%TYPE,
        p_fecha        IN tbl_reporte.fecha%TYPE,
        p_respuesta    OUT NUMBER
    ) AS
    BEGIN
      sp_actualizar_reporte(p_id_reporte, p_id_leccion, p_fecha, p_respuesta );  
    END;
  PROCEDURE sp_op_consultar_asistencia (
    p_id_asistencia IN tbl_asistencia.id_asistencia%TYPE,
    p_respuesta     OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_asistencia(p_id_asistencia, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_division (
        p_id_division IN tbl_division.id_division%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    ) AS
    BEGIN
        sp_consultar_division(p_id_division, p_respuesta);
    END;
    PROCEDURE sp_op_consultar_divisiones_seccion_lectiva (
        p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
        p_respuesta OUT SYS_REFCURSOR
    ) AS
    BEGIN
        sp_consultar_divisiones_seccion_lectiva(p_id_seccion_lectiva, p_respuesta);
    END;
  PROCEDURE sp_op_consultar_estudiante (
    p_id_estudiante IN tbl_estudiante.id_estudiante%TYPE,
    p_respuesta     OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_estudiante(p_id_estudiante, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_horario (
    p_id_horario IN tbl_horario.id_horario%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_horario(p_id_horario, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_horario_por_seccion_lectiva (
    p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_horario_por_seccion_lectiva(p_id_seccion_lectiva, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_leccion (
    p_id_leccion IN tbl_leccion.id_leccion%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_leccion(p_id_leccion, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_materia (
    p_id_materia IN tbl_materia.id_materia%TYPE,
    p_respuesta  OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_materia(p_id_materia, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_profesor (
    p_id_profesor IN tbl_profesor.id_profesor%TYPE,
    p_respuesta   OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_profesor(p_id_profesor, p_respuesta);
  END;
   PROCEDURE sp_op_consultar_profesor_por_materia (
    p_id_materia IN tbl_materia.id_materia%TYPE,
    p_respuesta   OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_profesor_por_materia(p_id_materia, p_respuesta);
  END;
   PROCEDURE sp_op_consultar_reporte (
     p_id_reporte IN tbl_reporte.id_reporte%TYPE,
     p_respuesta  OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_consultar_reporte(p_id_reporte, p_respuesta);
  END;
  PROCEDURE sp_op_consultar_seccion (
        p_id_seccion IN tbl_seccion.id_seccion%TYPE,
        p_respuesta  OUT SYS_REFCURSOR
    ) AS
    BEGIN
       sp_consultar_seccion(p_id_seccion, p_respuesta);
    END;
    PROCEDURE sp_op_guardar_division (
    p_nombre         IN tbl_division.nombre%TYPE,
    p_respuesta      OUT NUMBER
    ) AS
    BEGIN
      sp_guardar_division(p_nombre,p_respuesta);
    END;
  PROCEDURE sp_op_guardar_estudiante (
    p_identificacion     IN tbl_estudiante.identificacion%TYPE,
    p_nombre             IN tbl_estudiante.nombre%TYPE,
    p_apellido           IN tbl_estudiante.apellido%TYPE,
    p_correo             IN tbl_estudiante.correo%TYPE,
    p_telefono           IN tbl_estudiante.telefono%TYPE,
    p_estado             IN tbl_estudiante.estado%TYPE,
    p_respuesta          OUT NUMBER
  ) AS
  BEGIN
    sp_guardar_estudiante(p_identificacion, p_nombre, p_apellido, p_correo, p_telefono, p_estado, p_respuesta);
  END;
    PROCEDURE sp_op_guardar_horario(
    p_id_seccion_lectiva IN tbl_horario.id_seccion_lectiva%TYPE,
    p_id_horario         OUT tbl_horario.id_horario%TYPE,
    p_respuesta          OUT NUMBER
    ) AS
    BEGIN
     sp_guardar_horario(p_id_seccion_lectiva,p_id_horario, p_respuesta);
    END;
  PROCEDURE sp_op_guardar_lecciones_horario (
        p_lecciones IN T_LECCION_TAB,
        p_conflictos OUT T_CONFLICTO_TAB,
        p_respuesta       OUT NUMBER
    ) AS
    BEGIN
        sp_guardar_lecciones_horario(p_lecciones,p_conflictos,p_respuesta);
    END;
  PROCEDURE sp_op_guardar_materia (
    p_nombre    IN tbl_materia.nombre%TYPE,
    p_detalle   IN tbl_materia.detalle%TYPE,
    p_estado    IN tbl_materia.estado%TYPE,
    p_respuesta OUT NUMBER
  ) AS
  BEGIN
    sp_guardar_materia(p_nombre, p_detalle, p_estado, p_respuesta);
  END;
  PROCEDURE sp_op_guardar_profesor (
    p_identificacion IN tbl_profesor.identificacion%TYPE,
    p_nombre         IN tbl_profesor.nombre%TYPE,
    p_apellido       IN tbl_profesor.apellido%TYPE,
    p_correo         IN tbl_profesor.correo%TYPE,
    p_telefono       IN tbl_profesor.telefono%TYPE,
    p_estado         IN tbl_profesor.estado%TYPE,
    p_respuesta      OUT NUMBER
  ) AS
  BEGIN
    sp_guardar_profesor(p_identificacion, p_nombre, p_apellido, p_correo, p_telefono, p_estado, p_respuesta);
  END;
  PROCEDURE sp_op_guardar_profesor_materia (
        p_id_profesor   IN tbl_profesor.id_profesor%TYPE,
        p_id_materia    IN tbl_materia.id_materia%TYPE,
        p_respuesta     OUT NUMBER
    ) AS
    BEGIN
         sp_guardar_profesor_materia(p_id_profesor, p_id_materia, p_respuesta);
    END;
  PROCEDURE sp_op_guardar_reporte (
        p_id_leccion          IN tbl_leccion.id_leccion%TYPE,
        p_fecha                 IN tbl_reporte.fecha%TYPE,
        p_lote_asistencias      IN T_ASISTENCIA_TAB,
        p_respuesta      OUT NUMBER
    ) AS
    BEGIN
        sp_guardar_reporte( p_id_leccion, p_fecha, p_lote_asistencias, p_respuesta);
    END;
  PROCEDURE sp_op_guardar_seccion (
    p_id_numero_seccion IN tbl_seccion.id_numero_seccion%TYPE,
    p_id_grado          IN tbl_seccion.id_grado%TYPE,
    p_respuesta         OUT NUMBER
  ) AS
  BEGIN
    sp_guardar_seccion(p_id_numero_seccion, p_id_grado, p_respuesta);
  END;
  PROCEDURE sp_op_guardar_secciones_lectivas (
    p_anio IN tbl_seccion_lectiva.año%TYPE,
    p_secciones IN T_ID_SECCION_TAB,
    p_respuesta OUT NUMBER
  ) AS
  BEGIN
    sp_guardar_secciones_lectivas(p_anio, p_secciones, p_respuesta);
  END;
  PROCEDURE sp_op_guardar_tipo_asistencia (
    p_nombre    IN tbl_tipo_asistencia.nombre%TYPE,
    p_respuesta OUT NUMBER
  ) AS
  BEGIN
    sp_guardar_tipo_asistencia(p_nombre, p_respuesta);
  END;
  PROCEDURE sp_op_listar_asistencia_por_reporte (
        p_id_reporte IN tbl_reporte.id_reporte%TYPE,
        p_respuesta OUT SYS_REFCURSOR
    ) AS
  BEGIN
     sp_listar_asistencia_por_reporte(p_id_reporte,p_respuesta);
  END;
  PROCEDURE sp_op_listar_bloque_horario (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_bloque_horario(p_respuesta);
  END;
  PROCEDURE sp_op_listar_dia_semana (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_dia_semana(p_respuesta);
  END;
  PROCEDURE sp_op_listar_division (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_division(p_respuesta);
  END;
  PROCEDURE sp_op_listar_estudiante (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_estudiante(p_respuesta);
  END;
  PROCEDURE sp_op_listar_estudiante_por_seccion_lectiva (
     p_id_seccion_lectiva IN tbl_seccion_lectiva.id_seccion_lectiva%TYPE,
     p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_estudiante_por_seccion_lectiva(p_id_seccion_lectiva, p_respuesta);
  END;
  PROCEDURE sp_op_listar_grado (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_grado(p_respuesta);
  END;
  PROCEDURE sp_op_listar_horario (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_horario(p_respuesta);
  END;
  PROCEDURE sp_op_listar_leccion (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_leccion(p_respuesta);
  END;
  PROCEDURE sp_op_listar_leccion_por_profesor(
        p_id_profesor IN tbl_profesor.id_profesor%TYPE,
        p_respuesta OUT SYS_REFCURSOR
    ) AS
    BEGIN
        sp_listar_leccion_por_profesor(p_id_profesor,p_respuesta);
    END;
  PROCEDURE sp_op_listar_materia (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_materia(p_respuesta);
  END;
 PROCEDURE sp_op_listar_numero_seccion(
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_numero_seccion(p_respuesta);
  END;
  PROCEDURE sp_op_listar_profesor (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_profesor(p_respuesta);
  END;
  PROCEDURE sp_op_listar_reporte (
        p_respuesta OUT SYS_REFCURSOR
    ) AS 
    BEGIN
     sp_listar_reporte(p_respuesta);
    END;
  PROCEDURE sp_op_listar_seccion (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_seccion(p_respuesta);
  END;
  PROCEDURE sp_op_listar_seccion_lectiva (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_seccion_lectiva(p_respuesta);
  END;
  PROCEDURE sp_op_listar_tipo_asistencia (
    p_respuesta OUT SYS_REFCURSOR
  ) AS
  BEGIN
    sp_listar_tipo_asistencia(p_respuesta);
  END;
END OPERACIONES;
/

