{{config(enabled=true)}}

WITH sap_financial_postings AS (
    SELECT 
        "SAP Profit Center"
        ,"Material" AS "Material Original"
        ,CASE 
            WHEN "Material" LIKE '00%' THEN LTRIM("Material", '0')
            ELSE "Material"
        END AS "Material Trimmed"
    FROM (
        SELECT
            "Profit Center" AS "SAP Profit Center"
            ,"Material"
        FROM {{ref('sap_fact_financial_postings')}}
        GROUP BY ALL
    ) tbl
)

,ns_ad_dim_item AS (
    SELECT
        TO_CHAR("Class") AS "Class ID"
        ,"Item ID"
    FROM {{ref('ns_ad_dim_item')}}
    ORDER BY "Item ID"
)

,sap_to_ns_profit_center_gap_data AS (
    SELECT
        "SAP Profit Center"
        ,TO_CHAR("Class ID") AS "Class ID"
    FROM {{ref('stg_sap_to_ns_profit_center_gap')}}
)

,sap_to_ns_mapping AS (
    SELECT
        tbl1."SAP Profit Center"
        ,CASE
            WHEN tbl2."Class ID" IS NOT NULL THEN tbl2."Class ID"
            ELSE tbl3."Class ID"
        END AS "Class ID"
    FROM sap_financial_postings tbl1
    LEFT JOIN ns_ad_dim_item tbl2 ON tbl1."Material Trimmed" = tbl2."Item ID"
    LEFT JOIN sap_to_ns_profit_center_gap_data tbl3 ON tbl1."SAP Profit Center" = tbl3."SAP Profit Center"
    GROUP BY ALL
)

SELECT *
FROM sap_to_ns_mapping
WHERE "Class ID" IS NOT NULL
ORDER BY "Class ID"