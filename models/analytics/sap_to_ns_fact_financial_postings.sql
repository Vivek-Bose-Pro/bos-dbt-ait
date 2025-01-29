{{ config(enabled=true) }}

WITH sap_financial_postings AS (
    SELECT 
        *
        ,CASE 
            WHEN "Material" LIKE '00%' THEN LTRIM("Material", '0')
            ELSE "Material"
        END AS "Material Trimmed"
    FROM {{ref('sap_fact_financial_postings')}}
    WHERE "Source ID" != 'M_RCL_PRO'
        AND "Company Code" != 'US10'
)

,sales_transaction_joins AS (
    SELECT 
        tbl1.*
        ,TO_NUMERIC(tbl4."Subsidiary ID") AS "NetSuite Subsidiary ID"
        ,tbl4."Planning Region ID" AS "NetSuite Planning Region ID"
        ,tbl5."NetSuite Account" AS "NetSuite Account ID"
        ,tbl6."NetSuite Cost Center"
        ,CASE
            WHEN tbl7."Class" IS NOT NULL THEN TO_NUMERIC(tbl7."Class")
            ELSE TO_NUMERIC(tbl8."Class ID") 
        END AS "NetSuite Class ID"
    FROM sap_financial_postings tbl1
    INNER JOIN {{ref('sap_dim_prodcat_division')}} AS tbl2 ON tbl1."Static Product Category" = tbl2."Product Category" 
         AND tbl2."Reporting Division" = 'Professional Systems Division'
    LEFT JOIN {{ref('sap_dim_h_mra_pl_with_spend')}} AS tbl3 ON tbl1."Static Management Reporting Account" = tbl3."Management Reporting Account"
    LEFT JOIN {{ref('sap_to_ns_subsidiary_planning_region_mapping')}} AS tbl4 ON tbl1."Management Reporting Entity Key" = tbl4."Management Reporting Entity Key"
    LEFT JOIN {{ref('sap_to_ns_gl_account_mapping')}} AS tbl5 ON (
        (tbl1."GL Account" = -1 AND tbl3."Level Text 10" = tbl5."SAP MRA Level 10")
        OR (tbl1."GL Account" != -1 AND tbl1."GL Account" = tbl5."SAP Account")
    )
    LEFT JOIN {{ref('sap_to_ns_department_mapping')}} AS tbl6 ON tbl1."Cost Center" = tbl6."SAP Cost Center"
    LEFT JOIN {{ref('ns_ad_dim_item')}} AS tbl7 ON tbl1."Material Trimmed" = tbl7."Item ID"
    LEFT JOIN {{ref('stg_sap_to_ns_profit_center_gap')}} AS tbl8 ON tbl1."Profit Center" = tbl8."SAP Profit Center"
    WHERE tbl3."Level Text 5" = 'Actual Gross Margin'
    GROUP BY ALL
)

,other_transaction_joins AS (
    SELECT 
        tbl1.*
        ,TO_NUMERIC(tbl4."Subsidiary ID") AS "NetSuite Subsidiary ID"
        ,NULL AS "NetSuite Planning Region ID"
        ,tbl5."NetSuite Account" AS "NetSuite Account ID"
        ,tbl6."NetSuite Cost Center"
        ,CASE
            WHEN tbl7."Class" IS NOT NULL THEN TO_NUMERIC(tbl7."Class")
            ELSE TO_NUMERIC(tbl8."Class ID") 
        END AS "NetSuite Class ID"
    FROM sap_financial_postings tbl1
    INNER JOIN {{ref('sap_dim_prodcat_division')}} AS tbl2 ON tbl1."Static Product Category" = tbl2."Product Category" 
         AND tbl2."Reporting Division" = 'Professional Systems Division'
    LEFT JOIN {{ref('sap_dim_h_mra_pl_with_spend')}} AS tbl3 ON tbl1."Static Management Reporting Account" = tbl3."Management Reporting Account"
    LEFT JOIN {{ref('sap_to_ns_subsidiary_mapping')}} AS tbl4 ON tbl1."Management Reporting Entity Key" = tbl4."Management Reporting Entity Key"
    LEFT JOIN {{ref('sap_to_ns_gl_account_mapping')}} AS tbl5 ON (
        (tbl1."GL Account" = -1 AND tbl3."Level Text 10" = tbl5."SAP MRA Level 10")
        OR (tbl1."GL Account" != -1 AND tbl1."GL Account" = tbl5."SAP Account")
    )
    LEFT JOIN {{ref('sap_to_ns_department_mapping')}} AS tbl6 ON tbl1."Cost Center" = tbl6."SAP Cost Center"
    LEFT JOIN {{ref('ns_ad_dim_item')}} AS tbl7 ON tbl1."Material Trimmed" = tbl7."Item ID"
    LEFT JOIN {{ref('stg_sap_to_ns_profit_center_gap')}} AS tbl8 ON tbl1."Profit Center" = tbl8."SAP Profit Center"
    WHERE tbl3."Level Text 5" != 'Actual Gross Margin' OR tbl3."Level Text 5" IS NULL
    GROUP BY ALL
)

,transaction_union AS (
    SELECT *
    FROM sales_transaction_joins
    
    UNION

    SELECT *
    FROM other_transaction_joins
)

SELECT *
FROM transaction_union