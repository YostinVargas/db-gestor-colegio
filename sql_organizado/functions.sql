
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

