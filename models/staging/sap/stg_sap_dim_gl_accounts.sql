{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        GL_NUMBER AS "GL Number"
        ,SAP_LONG_DESC AS "SAP Long Description"
        ,GROUP_ACCT AS "Group Account"
        ,BAL_SHEET_FLG AS "Balance Sheet Flag"
        ,GL_ACCT_GROUP AS "GL Account Group"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_GL_ACCOUNTS
)

SELECT *
FROM source