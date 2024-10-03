{{config(schema='STAGING',enabled=false)}}

WITH source AS (
        SELECT
            SYS_ID AS "System ID"
            ,SYSTEM_NAME AS "System Name"
            ,ACTIVE_FLG AS "Active Flag"
            ,SOURCE_SYS AS "Source System"
            ,FCST_ACTUAL_START_MO AS "FCST Actual Start Month"
            ,ACTUALS_END_PERIOD AS "Actuals End Period"
            ,FCST_TARG_START_PERIOD AS "FCST Target Start Period"
            ,SYSL1 AS "SYSL1"
        FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_GFS_SYSTEM_TABLE
)

SELECT *
FROM source