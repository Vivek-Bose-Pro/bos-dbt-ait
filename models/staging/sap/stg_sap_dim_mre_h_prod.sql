{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        HYP_ENTITY AS "Hyperion Entity"
        ,COMP_CODE AS "Company Code"
        ,MR_TYPE AS "Management Reporting Type"
        ,MRE AS "Management Reporting Entity"
        ,MRE_KEY AS "Management Reporting Entity Key"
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
        ,LEVELKEY5 AS "Level Key 5"
        ,LEVELID5 AS "Level ID 5"
        ,LEVELTXT5 AS "Level Text 5"
        ,LEVELKEY6 AS "Level Key 6"
        ,LEVELID6 AS "Level ID 6"
        ,LEVELTXT6 AS "Level Text 6"
        ,LEVELKEY7 AS "Level Key 7"
        ,LEVELID7 AS "Level ID 7"
        ,LEVELTXT7 AS "Level Text 7"
        ,LEVELKEY8 AS "Level Key 8"
        ,LEVELID8 AS "Level ID 8"
        ,LEVELTXT8 AS "Level Text 8"
        ,HIERARCHY_NAME AS "Hierarchy Name"
        ,HIERARCHY_ID AS "Hierarchy ID"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_MRE_H_PROD
)

SELECT *
FROM source