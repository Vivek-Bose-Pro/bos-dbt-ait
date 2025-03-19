/*
 * The hierarchy will be broken apart within power bi
 * 
 * */


-- Hierarchy built with all customers from NetSuite and SAP
{{config(schema='STAGING',enabled=true)}}

WITH RECURSIVE CustomerHierarchy
     ("Hierarchy", "ID Customer", "Depth") AS
     
     (
      SELECT Coalesce ("Company Name", "Alt Name") || ' (' || "Entity ID" || ')' AS Hierarchy, "ID Customer", 1 AS "Depth"
        FROM (
              SELECT "Company Name", "Alt Name", "Entity ID", Cast ("ID Customer" AS VARCHAR) AS "ID Customer"
                FROM  {{ ref('ns_ad_dim_customer') }}
               WHERE "Parent" = "ID Customer"
            
              UNION ALL

              SELECT "Customer Name" AS "Company Name", NULL AS "Alt Name", "Customer Id" AS "Entity ID", "Id" AS "ID Customer"
                FROM {{ ref('stg_sap_customers_created') }}
               WHERE "Parent Id" IS NULL
             )
  
      UNION ALL
  
      SELECT "Hierarchy" || '|' || Coalesce (Children."Company Name", Children."Alt Name") || ' (' || Children."Entity ID" || ')' AS "Hierarchy",
             Children."ID Customer",
             CustomerHierarchy."Depth" + 1 AS "Depth"
        FROM        
             (
              SELECT "Company Name", "Alt Name", "Entity ID", Cast ("ID Customer" AS VARCHAR) AS "ID Customer", Cast (Cast ("Parent" AS INT) AS VARCHAR) AS "Parent"
                FROM {{ ref('ns_ad_dim_customer') }} AS Children
            
              UNION ALL

              SELECT "Customer Name" AS "Company Name", NULL AS "Alt Name", "Customer Id" AS "Entity ID", "Id" AS "ID Customer", "Parent Id" AS "Parent"
                FROM {{ ref('stg_sap_customers_created') }}
             ) AS Children
            
             INNER JOIN CustomerHierarchy
                ON CustomerHierarchy."ID Customer" = Children."Parent"
               AND Children."Parent" <> Children."ID Customer"
     )
-- First: NetSuite customers
SELECT
       Cast (Customers."ID Customer" AS VARCHAR)                    AS "Id",
       Coalesce (
            CRM."Account", 
            'ERP.' || Customers."ID Customer"
       )                                                            AS "CRM Id",       
       Customers."Entity ID"                                        AS "Customer Id",
       Coalesce (
            Customers."Company Name",
            Customers."Alt Name"
       )                                                            AS "Customer Name",
       Coalesce (
            Customers."Company Name",
            Customers."Alt Name"
       ) || ' (' || Customers."Entity ID" || ')'                    AS "Customer Name and Id",
       Cast (Customers."Parent" AS VARCHAR)                         AS "Parent Id",
       ParentCustomers."Entity ID"                                  AS "Parent Customer Id",
       Coalesce (
            ParentCustomers."Company Name",
            ParentCustomers."Alt Name"
       )                                                            AS "Parent Customer Name",
       CustomerHierarchy."Hierarchy"                                AS "Hierarchy",
       CustomerHierarchy."Depth"                                    AS "Hierarchy Depth",
       Customers."Sales Representative"                             AS "Customer Salesperson Id", 
       SalesTeam."First Name" || ' ' || SalesTeam."Last Name"       AS "Customer Salesperson",    
       CRM."Owner ID"                                               AS "CRM Account Owner Id",
       CRM."Owner Name"                                             AS "CRM Account Owner",
       Customers."Partner"                                          AS "Customer Partner Id",
       Partners."Company Name"                                      AS "Customer Partner",
       Customers."CSEG BPRO Region"                                 AS "Planning Region Id",
       PlanningRegions."Name"                                       AS "Planning Region",
       CRM."Territory ID"                                           AS "Sales Territory Id",
       CRM."Territory Name"                                         AS "Sales Territory",
       Customers."Category ID"                                      AS "Customer Category Id",
       Customers."Category"                                         AS "Customer Category",
       CRM."Purchase Mode"                                          AS "Purchase Mode",
       CRM."Dealer Classification"                                  AS "Customer Classification",
       CRM."RFM Level"                                              AS "RFM Level",
       CASE Customers."Repair Provider"
            WHEN 'T' THEN 'Yes'
            ELSE 'No'
        END                                                         AS "Repair Provider",
       Currencies."Name Currency"                                   AS "ERP Currency",
       Customers."Price Level"                              AS "ERP Default Price Level",
       CRM."Currency Name"                                          AS "CRM Currency",
       CRM."Price List Name"                                        AS "CRM Price Level",
       Customers."Payment Terms ID"                                            AS "Payment Terms Id",
       Customers."Payment Terms"                                   AS "Payment Terms",        
       Customers."Balance Search"                                   AS "AR Balance (ERP Currency)",
       Customers."Consolidated Balance Search"                           AS "Consolidated AR Balance (ERP Currency)",
       Customers."Credit Limit"                                     AS "Credit Limit (ERP Currency)",
       CASE Customers."On Credit Hold"
            WHEN 'T' THEN 'Yes'
            ELSE 'No'
        END                                                         AS "Credit Hold",
       CRM."Current FY Account Goal"                                AS "Account Goal (CRM Currency)",
       CRM."Account Stage"                                          AS "Account Stage",
       CASE Customers."Is Person"
            WHEN 'T' THEN 'Yes' 
            ELSE 'No'
        END                                                         AS "Person",
       DefaultShippingAddresses."ZIP_ENTITYADDRESS"                 AS "Postal Code",
       DefaultShippingAddresses."STATE_ENTITYADDRESS"               AS "State or Province",
       Countries.STANDARDIZED_NAME                                  AS "Country",
       Countries.ISO_3                                              AS "Country Code",
       DefaultShippingAddresses."COUNTRY_ENTITYADDRESS"             AS "Country (Source)",
       Cast (Customers."Date Created" AS Date)                      AS "Date Created in ERP",
       CASE Customers."Is Inactive" 
            WHEN 'T' THEN 'Inactive'
            ELSE 'Active'
        END                                                         AS "Status in ERP",
       Cast (CRM."Created On" AS Date)                              AS "Date Created in CRM",
       CRM."Status"                                                 AS "Status in CRM",
       'NetSuite'                                                   AS "Record Source"
  FROM 
       {{ ref('ns_ad_dim_customer') }} AS Customers

        LEFT JOIN {{ ref('ns_ad_dim_customer') }} AS ParentCustomers
          ON ParentCustomers."ID Customer" = Customers."Parent"

        LEFT JOIN CustomerHierarchy 
          ON CustomerHierarchy."ID Customer" = Cast (Customers."ID Customer" AS VARCHAR)
        
        LEFT JOIN {{ ref('stg_ns_ad_entity_address') }} AS DefaultShippingAddresses
          ON DefaultShippingAddresses.NKEY_ENTITYADDRESS = Customers."Default Shipping Address"
        
        LEFT JOIN {{ ref('ns_fact_employee') }} AS SalesTeam
          ON SalesTeam."Internal ID" = Customers."Sales Representative"
        
        LEFT JOIN {{ ref('ns_fact_partner') }} AS Partners
          ON Partners."Internal ID" = Customers."Partner"
        
        LEFT JOIN {{ ref('ns_ad_dim_currency') }} AS Currencies
          ON Currencies."ID Currency" = Customers."Currency"
        
        LEFT JOIN {{ ref('ns_dim_planning_region') }} AS PlanningRegions
          ON PlanningRegions."Internal ID" = Customers."CSEG BPRO Region"
        
        LEFT JOIN {{ ref('crm_accounts') }}  AS CRM
          ON CRM."Account" = Customers."External ID"
         AND CRM."Status" = 'Active'

        LEFT JOIN {{ ref('stg_country_standardization') }} AS Countries
          ON Countries.SOURCE_COUNTRY = DefaultShippingAddresses.COUNTRY_ENTITYADDRESS
        
UNION ALL

-- SAP Customers
SELECT
       Customers."Id"                                               AS "Id",
       Coalesce (
            Crm."Account", 
            'SAP.' || Customers."Id"
       )                                                            AS "CRM Id",       
       Customers."Customer Id"                                      AS "Customer Id",
       Customers."Customer Name"                                    AS "Customer Name",
       Customers."Customer Name"
          || ' (' || Customers."Customer Id" || ')'                 AS "Customer Name and Id",
       Customers."Parent Id"                                        AS "Parent Id",
       ParentCustomers."Customer Id"                                AS "Parent Customer Id",
       ParentCustomers."Customer Name"                              AS "Parent Customer Name",
       CustomerHierarchy."Hierarchy"                                AS "Hierarchy",
       CustomerHierarchy."Depth"                                    AS "Hierarchy Depth",
       NULL                                                         AS "Customer Salesperson Id", 
       NULL                                                         AS "Customer Salesperson",    
       CRM."Owner ID"                                               AS "CRM Account Owner Id",
       CRM."Owner Name"                                             AS "CRM Account Owner",
       NULL                                                         AS "Customer Partner Id",
       NULL                                                         AS "Customer Partner",
       Customers."Planning Region Id"                               AS "Planning Region Id",
       Customers."Planning Region"                                  AS "Planning Region",
       CRM."Territory ID"                                           AS "Sales Territory Id",
       CRM."Territory Name"                                         AS "Sales Territory",
       Customers."Category Id"                                      AS "Category Id",
       Customers."Category"                                         AS "Customer Category",
       CRM."Purchase Mode"                                          AS "Purchase Mode",
       CRM."Dealer Classification"                                  AS "Customer Classification",
       CRM."RFM Level"                                              AS "RFM Level",
       'No'                                                         AS "Repair Provider",
       Customers."ERP Currency"                                     AS "ERP Currency",
       NULL                                                         AS "ERP Default Price Level",
       CRM."Currency Name"                                          AS "CRM Currency",
       CRM."Price List Name"                                        AS "CRM Price Level",
       NULL                                                         AS "Payment Terms Id",
       NULL                                                         AS "Payment Terms",        
       NULL                                                         AS "AR Balance (ERP Currency)",
       NULL                                                         AS "Consolidated AR Balance (ERP Currency)",
       NULL                                                         AS "Credit Limit (ERP Currency)",
       NULL                                                         AS "Credit Hold",
       CRM."Current FY Account Goal"                                AS "Account Goal (CRM Currency)",
       CRM."Account Stage"                                          AS "Account Stage",
       NULL                                                         AS "Person",
       Customers."Postal Code"                                      AS "Postal Code",
       Customers."State or Province"                                AS "State or Province",
       Countries.STANDARDIZED_NAME                                  AS "Country",
       Countries.ISO_3                                              AS "Country Code",
       Customers."Country"                                          AS "Country (Source)",
       Customers."Date Created in ERP"                              AS "Date Created in ERP",
       NULL                                                         AS "Status in ERP",
       Cast (CRM."Created On" AS Date)                              AS "Date Created in CRM",
       CRM."Status"                                                 AS "Status in CRM",
       'SAP'                                                        AS "Record Source"
  FROM {{ ref('stg_sap_customers_created') }} AS Customers

        LEFT JOIN {{ ref('crm_accounts') }}  AS CRM
          ON CRM."Customer ID" = Customers."Customer Id"
         AND CRM."Status" = 'Active'
         AND Customers."Join MSD" = true

        LEFT JOIN CustomerHierarchy
          ON CustomerHierarchy."ID Customer" = Customers."Id"

        LEFT JOIN {{ ref('stg_sap_customers_created') }} AS ParentCustomers
          ON ParentCustomers."Id" = Customers."Parent Id"

        LEFT JOIN {{ ref('stg_country_standardization') }} AS Countries
          ON Countries.SOURCE_COUNTRY = Customers."Country"