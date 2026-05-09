-- =========================================================
-- RESET COMPLETO DEL ESQUEMA
-- =========================================================

ALTER SESSION SET CONTAINER = FREEPDB1;

-- ---------------------------------------------------------
-- Eliminar usuario si existe
-- ---------------------------------------------------------

BEGIN
    EXECUTE IMMEDIATE 'DROP USER USR_GESTOREST CASCADE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1918 THEN
            RAISE;
        END IF;
END;
/

-- ---------------------------------------------------------
-- Eliminar rol si existe
-- ---------------------------------------------------------

BEGIN
    EXECUTE IMMEDIATE 'DROP ROLE ROL_GESTOREST';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1919 THEN
            RAISE;
        END IF;
END;
/

-- =========================================================
-- CREACIÓN DEL USUARIO
-- =========================================================

CREATE USER USR_GESTOREST
IDENTIFIED BY Dev2026
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA UNLIMITED ON USERS;

-- =========================================================
-- PERFIL
-- =========================================================

BEGIN
    EXECUTE IMMEDIATE 'DROP PROFILE PRF_GESTOREST CASCADE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2380 THEN
            RAISE;
        END IF;
END;
/

CREATE PROFILE PRF_GESTOREST LIMIT
    FAILED_LOGIN_ATTEMPTS 3
    PASSWORD_LIFE_TIME 60
    PASSWORD_REUSE_MAX 5
    PASSWORD_GRACE_TIME 15;

ALTER USER USR_GESTOREST PROFILE PRF_GESTOREST;

-- =========================================================
-- CREACIÓN DEL ROL
-- =========================================================

CREATE ROLE ROL_GESTOREST;

-- =========================================================
-- PRIVILEGIOS
-- =========================================================

GRANT CREATE SESSION           TO ROL_GESTOREST;
GRANT CREATE TABLE             TO ROL_GESTOREST;
GRANT CREATE VIEW              TO ROL_GESTOREST;
GRANT CREATE SEQUENCE          TO ROL_GESTOREST;
GRANT CREATE PROCEDURE         TO ROL_GESTOREST;
GRANT CREATE TRIGGER           TO ROL_GESTOREST;
GRANT CREATE SYNONYM           TO ROL_GESTOREST;
GRANT CREATE MATERIALIZED VIEW TO ROL_GESTOREST;
GRANT CREATE TYPE              TO ROL_GESTOREST;
GRANT CREATE JOB               TO ROL_GESTOREST;

-- =========================================================
-- ASIGNAR ROL AL USUARIO
-- =========================================================

GRANT ROL_GESTOREST TO USR_GESTOREST;

-- =========================================================
-- MENSAJE FINAL
-- =========================================================

BEGIN
    DBMS_OUTPUT.PUT_LINE('Schema USR_GESTOREST recreado correctamente.');
END;
/