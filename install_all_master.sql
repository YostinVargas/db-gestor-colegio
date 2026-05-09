-- Master de instalación de todo el proyecto Oracle
-- Ejecutar desde la raíz del proyecto:
--   sqlplus usuario/clave@servicio @install_all_master.sql

SET DEFINE OFF
SET ECHO ON
SET FEEDBACK ON
SET VERIFY OFF
SET TERMOUT ON
SET SERVEROUTPUT ON SIZE 1000000

REM Ejecuta el instalador ordenado que llama a cada script del proyecto.
@/scripts/sql_organizado/install_all.sql

PROMPT ------------------------------------------------------------
PROMPT Instalación completa del proyecto Oracle finalizada.
PROMPT ------------------------------------------------------------
