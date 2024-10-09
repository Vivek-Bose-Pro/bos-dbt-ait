/*
 * This script has a join with NS_AD_DIM_CUSTOMER, but it will need to be updated to reference the entire output of Customers - All ERP.sql
 *
 * Then, it should be unioned with the output of Customers - All ERP.sql
 *
 * */
{{config(schema='STAGING',enabled=true)}}

WITH RECURSIVE CustomerHierarchy
     ("Hierarchy", "CRM Id", "Depth") AS
     (
      SELECT 
             "Account Name" || Coalesce (' (' || "Customer ID" || ')', '') AS "Hierarchy",
             "Account" AS "CRM Id",
             1 AS "Depth"
        FROM {{ ref('crm_accounts') }} 
       WHERE "Parent Account ID" IS NULL
  
       UNION ALL
  
      SELECT "Hierarchy" || '|' || Children."Account Name" || Coalesce (' (' || Children."Customer ID" || ')', '') AS "Hierarchy",
             Children."Account" AS "CRM Id",
             CustomerHierarchy."Depth" + 1 AS "Depth"
        FROM {{ ref('crm_accounts') }} AS Children
             INNER JOIN CustomerHierarchy
                ON CustomerHierarchy."CRM Id" = Children."Parent Account ID"
     )

SELECT 
       Cast (-ROW_NUMBER () OVER (ORDER BY CRM."Account") AS VARCHAR)      AS "Id", /* this field won't be used in reporting, but i don't want it to be blank */
       CRM."Account"                                                       AS "CRM Id",
       CRM."Customer ID"                                                   AS "Customer Id",
       CRM."Account Name"                                                  AS "Customer Name",
       CRM."Account Name" 
          || CASE WHEN CRM."Customer ID" IS NULL THEN '' 
             ELSE ' (' || CRM."Customer ID" || ')'
             END                                                           AS "Customer Name and Id",
       Cast (Erp_Parents."ID Customer" AS VARCHAR)                         AS "Parent Id",
       CASE         
            WHEN Parents."Account" IS NULL THEN CRM."Customer ID"          
            ELSE Parents."Customer ID"       
        END                                                                AS "Parent Customer Id",
       CASE         
            WHEN Parents."Account" IS NULL THEN CRM."Account Name"         
            ELSE Parents."Account Name"      
        END                                                                AS "Parent Customer Name",
       CustomerHierarchy."Hierarchy"                                       AS "Hierarchy",
       CustomerHierarchy."Depth"                                           AS "Hierarchy Depth",
       NULL                                                                AS "Customer Salesperson Id",
       NULL                                                                AS "Customer Salesperson",
       CRM."Owner ID"                                                      AS "CRM Account Owner Id",
       CRM."Owner Name"                                              AS "CRM Account Owner",
       NULL                                                                AS "Customer Partner Id",
       CRM."Partner"                                         AS "Customer Partner",
       NULL                                                                AS "Planning Region Id",
       NULL                                                                AS "Planning Region",   
       CRM."Territory ID"                                                  AS "Sales Territory Id",
       CRM."Territory Name"                                                AS "Sales Territory",
       NULL                                                                AS "Customer Category Id",
       CRM."Client Type"                                                   AS "Customer Category",
       CRM."Purchase Mode"                                                 AS "Purchase Mode",
       CRM."Dealer Classification"                                         AS "Customer Classification",
       CRM."RFM Level"                                                     AS "RFM Level",
       'No'                                                                AS "Repair Provider",
       NULL                                                                AS "ERP Currency",
       NULL                                                                AS "ERP Default Price Level",
       CRM."Currency Name"                                                 AS "CRM Currency",
       CRM."Price List Name"                                               AS "CRM Price Level",    
       NULL                                                                AS "Payment Terms Id",
       NULL                                                                AS "Payment Terms",
       NULL                                                                AS "AR Balance (ERP Currency)",
       NULL                                                                AS "Consolidated AR Balance (ERP Currency)",
       NULL                                                                AS "Credit Limit (ERP Currency)",
       NULL                                                                AS "Credit Hold",
       CRM."Current FY Account Goal"                                       AS "Account Goal (CRM Currency)",
       CRM."Account Stage"                                                 AS "Account Stage",
       NULL                                                                AS "Person",
       CRM."Billing ZIP/Postal Code"                                       AS "Postal Code",
       CRM."Address 1 State/Province"                                      AS "State or Province",
       Countries.STANDARDIZED_NAME                                         AS "Country",
       Countries.ISO_3                                                     AS "Country Code",
       CRM."Address 1 Country"                                             AS "Country (Source)",             
       NULL                                                                AS "Date Created in ERP",
       NULL                                                                AS "Status in ERP",
       Cast (CRM."Created On" AS Date)                                     AS "Date Created in CRM",
       CRM."Status"                                                        AS "Status in CRM",
       'CRM'                                                               AS "Record Source"

  FROM {{ ref('crm_accounts') }} AS CRM

     /* the following join will need to be replaced with a reference to the combination of NetSuite + SAP on "CRM Id" */
        LEFT JOIN {{ ref('stg_customers_all_erp') }} AS ERP_Customers
          ON ERP_Customers."CRM Id" = CRM."Account"
         AND CRM."Status" = 'Active'
  
        LEFT JOIN CustomerHierarchy
          ON CustomerHierarchy."CRM Id" = CRM."Account"
  
        LEFT JOIN {{ ref('crm_accounts') }} AS Parents
          ON Parents."Account" = CRM."Parent Account ID"
         AND Parents."Account Name" IS NOT NULL
  
        LEFT JOIN {{ ref('ns_ad_dim_customer') }} AS ERP_Parents
          ON ERP_Parents."External ID" = Parents."Account"
         AND CRM."Status" = 'Active'
 
        LEFT JOIN {{ ref('stg_country_standardization') }} AS Countries
          ON Countries.SOURCE_COUNTRY = CRM."Address 1 Country"

 WHERE 
       ERP_Customers."Id" IS NULL      /* Will need to be updated to 'where ERP Customers."Id" IS NULL' */
   AND CRM."Merged" = 'F'