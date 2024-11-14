{{ config(enabled=true) }}

WITH sap_financial_postings AS (
    SELECT *
    FROM {{ref('sap_fact_financial_postings')}}
    WHERE "Source ID" != 'M_RCL_PRO'
        AND "Company Code" != 'US10'
)

,sales_transaction_joins AS (
    SELECT 
        tbl1.*
        ,tbl4."Subsidiary ID" AS "NetSuite Subsidiary ID"
        ,tbl4."Planning Region ID" AS "NetSuite Planning Region ID"
        ,tbl5."NetSuite Account" AS "NetSuite Account ID"
        ,LISTAGG(tbl6."Class ID",', ') AS "NetSuite Class IDs"
        ,tbl7."NetSuite Cost Center"
    FROM sap_financial_postings tbl1
    INNER JOIN {{ref('sap_dim_prodcat_division')}} AS tbl2 ON tbl1."Static Product Category" = tbl2."Product Category" 
         AND tbl2."Reporting Division" = 'Professional Systems Division'
    LEFT JOIN {{ref('sap_dim_h_mra_pl_with_spend')}} AS tbl3 ON tbl1."Static Management Reporting Account" = tbl3."Management Reporting Account"
    LEFT JOIN {{ref('sap_to_ns_subsidiary_planning_region_mapping')}} AS tbl4 ON tbl1."Management Reporting Entity Key" = tbl4."Management Reporting Entity Key"
    LEFT JOIN {{ref('sap_to_ns_gl_account_mapping')}} AS tbl5 ON tbl1."GL Account" = tbl5."SAP Account"
    LEFT JOIN {{ref('sap_to_ns_classification_mapping')}} AS tbl6 ON tbl1."Profit Center" = tbl6."SAP Profit Center"
    LEFT JOIN {{ref('sap_to_ns_department_mapping')}} AS tbl7 ON tbl1."Cost Center" = tbl7."SAP Cost Center"
    WHERE tbl3."Level Text 5" = 'Actual Gross Margin'
    GROUP BY ALL
)

,other_transaction_joins AS (
    SELECT 
        tbl1.*
        ,tbl4."Subsidiary ID" AS "NetSuite Subsidiary ID"
        ,NULL AS "NetSuite Planning Region ID"
        ,tbl5."NetSuite Account" AS "NetSuite Account ID"
        ,LISTAGG(tbl6."Class ID",', ') AS "NetSuite Class IDs"
        ,tbl7."NetSuite Cost Center"
    FROM sap_financial_postings tbl1
    INNER JOIN {{ref('sap_dim_prodcat_division')}} AS tbl2 ON tbl1."Static Product Category" = tbl2."Product Category" 
         AND tbl2."Reporting Division" = 'Professional Systems Division'
    LEFT JOIN {{ref('sap_dim_h_mra_pl_with_spend')}} AS tbl3 ON tbl1."Static Management Reporting Account" = tbl3."Management Reporting Account"
    LEFT JOIN {{ref('sap_to_ns_subsidiary_planning_region_mapping')}} AS tbl4 ON tbl1."Management Reporting Entity Key" = tbl4."Management Reporting Entity Key"
    LEFT JOIN {{ref('sap_to_ns_gl_account_mapping')}} AS tbl5 ON tbl1."GL Account" = tbl5."SAP Account"
    LEFT JOIN {{ref('sap_to_ns_classification_mapping')}} AS tbl6 ON tbl1."Profit Center" = tbl6."SAP Profit Center"
    LEFT JOIN {{ref('sap_to_ns_department_mapping')}} AS tbl7 ON tbl1."Cost Center" = tbl7."SAP Cost Center"
    WHERE tbl3."Level Text 5" != 'Actual Gross Margin'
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