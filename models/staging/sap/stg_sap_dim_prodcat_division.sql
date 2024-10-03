{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,HIERARCHY_NAME AS "Hierarchy Name"
        ,HIEID AS "Hierarchy ID"
        ,PRODCAT AS "Product Category"
        ,LEAF_TXT AS "Leaf Text"
        ,NODEID AS "Node ID"
        ,LEVELKEY1 AS "Level Key 1"
        ,LEVELID1 AS "Level ID 1"
        ,LEVELTXT1 AS "Level Text 1"
        ,LEVELKEY2 AS "Level Key 2"
        ,LEVELID2 AS "Level ID 2"
        ,LEVELTXT2 AS "Level Text 2"
        ,LEVELKEY3 AS "Level Key 3"
        ,LEVELID3 AS "Level ID 3"
        ,LEVELTXT3 AS "Level Text 3"
        ,LEVELKEY4 AS "Level Key 4"
        ,LEVELID4 AS "Level ID 4"
        ,LEVELTXT4 AS "Level Text 4"
        ,REPORTING_DIVISION AS "Reporting Division"
        ,REPORTING_GROUP AS "Reporting Group"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_PRODCAT_DIVISION
)

SELECT *
FROM source