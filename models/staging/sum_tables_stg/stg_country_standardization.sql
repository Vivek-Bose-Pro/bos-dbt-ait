{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        SOURCE_COUNTRY,
        ISO_2,
        ISO_3,
        STANDARDIZED_NAME,
        PLANNING_REGION_ID NUMBER,
    FROM BOS_DB.RAW.COUNTRY_STANDARDIZATION 
)

SELECT *
FROM source
