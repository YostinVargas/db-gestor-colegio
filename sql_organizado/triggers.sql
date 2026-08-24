-- Archivo generado automáticamente: triggers.sql
-- Fuente original: DEV-FINAL-2025-GESTIONCTP.sql

--------------------------------------------------------
--  DDL for Trigger TRG_GENERAR_DIVISION_ID
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE TRIGGER "USR_GESTOREST"."TRG_GENERAR_DIVISION_ID" 
BEFORE INSERT ON USR_GESTOREST.TBL_DIVISION
FOR EACH ROW
BEGIN
    -- Obtener el siguiente valor de la secuencia y generar el ID personalizado
    :NEW.id_division := 'DIV-' || TO_CHAR(seq_division_id.NEXTVAL);
END;
/

ALTER TRIGGER "USR_GESTOREST"."TRG_GENERAR_DIVISION_ID" ENABLE;

--------------------------------------------------------
--  DDL for Trigger TRG_LIMITE_TBL_DIVISION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE TRIGGER "USR_GESTOREST"."TRG_LIMITE_TBL_DIVISION" BEFORE INSERT ON USR_GESTOREST.TBL_DIVISION
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    -- Contar registros existentes
    SELECT COUNT(*) INTO v_count FROM USR_GESTOREST.TBL_DIVISION;
    -- Verificar límite
    IF v_count >= 5 THEN
        RAISE_APPLICATION_ERROR(-20001,  ' No se pueden insertar más de 5 registros en TBL_DIVISION');
    END IF;
END;
/

ALTER TRIGGER "USR_GESTOREST"."TRG_LIMITE_TBL_DIVISION" ENABLE;

--------------------------------------------------------
--  DDL for Trigger TRG_GENERAR_DIVISION_ID
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE TRIGGER "USR_GESTOREST"."TRG_GENERAR_DIVISION_ID" 
BEFORE INSERT ON USR_GESTOREST.TBL_DIVISION
FOR EACH ROW
BEGIN
    -- Obtener el siguiente valor de la secuencia y generar el ID personalizado
    :NEW.id_division := 'DIV-' || TO_CHAR(seq_division_id.NEXTVAL);
END;
/

ALTER TRIGGER "USR_GESTOREST"."TRG_GENERAR_DIVISION_ID" ENABLE;

--------------------------------------------------------
--  DDL for Trigger TRG_LIMITE_TBL_DIVISION
--------------------------------------------------------
  CREATE OR REPLACE EDITIONABLE TRIGGER "USR_GESTOREST"."TRG_LIMITE_TBL_DIVISION" BEFORE INSERT ON USR_GESTOREST.TBL_DIVISION
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    -- Contar registros existentes
    SELECT COUNT(*) INTO v_count FROM USR_GESTOREST.TBL_DIVISION;
    -- Verificar límite
    IF v_count >= 5 THEN
        RAISE_APPLICATION_ERROR(-20001,  ' No se pueden insertar más de 5 registros en TBL_DIVISION');
    END IF;
END;
/

ALTER TRIGGER "USR_GESTOREST"."TRG_LIMITE_TBL_DIVISION" ENABLE;
