{{config(schema='STAGING',enabled=true)}}

WITH Sales
  AS (
      SELECT 
             'SAP.' || Sales."Billing Document - Key"                   AS "Id",
             Sales."Billing Document - Key"                             AS "Transaction",
             Sales."Document Date - Key"                                AS "Created On Date",
             Sales."Billing Date - Key"                                 AS "Transaction Date",
             Map.SUBSIDIARY_ID                                          AS "Subsidiary Id",
             Map.PLANNING_REGION_ID                                     AS "Planning Region Id",
             Map.GCS                                                    AS "Non-Pro Channel",
             Relationships.CUSTOMER_UNIQUE_ID                           AS "Customer Id",
             'SAP.' || Sales."Employee Responsible - Key"               AS "Transaction Salesperson Id",
             -1                                                         AS "Transaction Partner Id",
             'SAP.' || Sales."Employee Responsible - Key"               AS "Transaction Owner Id",
             Sales."Customer PO Number - Key"                           AS "Customer PO Number",
             CASE Sales."Canceled Billing Doc - Key"
                  WHEN 'X' THEN 'Yes'
                  ELSE 'No'
              END                                                       AS "Reversal",
             CASE 
                  WHEN Contains (
                         Sales."SD Document Category - Text",
                         'Credit'
                      ) 
                  THEN 'creditmemo'
                  ELSE 'invoice'                                          
              END                                                       AS "Record Type",
             CASE 
                  WHEN Contains (
                          Sales."SD Document Category - Text",
                          'Credit'
                       ) 
                  THEN 'CustCred.B'
                  ELSE 'CustInvc.B'                                          
              END                                                       AS "Status Key",
             'Yes'                                                      AS "Posting",
             -1                                                         AS "Posting Period Id",
             Sales."Sales Document"                                     AS "Source Transaction",
             0                                                          AS "Line Sequence Number",
             ''                                                         AS "Line Closed Status",
             Sales."Document Currency - Key"                            AS "Transaction Currency",
             1                                                          AS "Exchange Rate to Local Currency",
             '4.100'                                                    AS "Consolidated Rate Key",
             Items.ID                                                   AS "Item Id",
             Items."Class ID"                                           AS "Class Id",
             Items."Type"                                               AS "Item Type",
             'No'                                                       AS "Kit Component",
             NULL                                                       AS "Parent Kit Line Id",
             Sales."Quantity"                                           AS "Quantity",
             NULL                                                       AS "Rate Amount (TC)",
             NULL                                                       AS "Rate Percent",
             NullIf (
              Sales."Net Management Sales Local",
              ''
             )::NUMBER (18, 2)                                          AS "Net Management Sales Local",
             NullIf (
              Sales."Freight Local",
              ''
             )::NUMBER (18, 2)                                          AS "Freight Local",
             NullIf (
              Sales."Net Management Sales USD Actual",
              ''
             )::NUMBER (18, 2)                                          AS "Net Management Sales USD Actual",
             NullIf (
              Sales."Freight USD Actual",
              ''
             )::NUMBER (18, 2)                                          AS "Freight USD Actual",
             Sales."Plant - Key",
             Sales."Material - Key",
             Sales."Shipping Conditions - Key",
             Sales."Shipping Conditions - Text",
             Sales."Billing Item - Key"                                 AS "Billing Item"
        FROM {{ ref('sap_csv_invoices') }} AS Sales

              -- this join provides the unique customer id
              LEFT JOIN {{ ref('stg_sap_relationships_customers_transactions') }} AS Relationships
                ON Relationships.SOLD_TO_NUMBER = Sales."Sold-To Party - Key"
               AND Relationships.SHIP_TO_NUMBER = Sales."Ship-To Party - Key"
      
              -- this join provides the planning region and subsidiary ids
              -- the sales office and sales group can be blank, so i'm setting a default value
              LEFT JOIN {{ ref('stg_sap_to_netsuite_sub_reg_map') }} AS Map
                ON Map.SALES_ORGANIZATION = Sales."Sales Organization - Key"
               AND Map.SALES_OFFICE       = Coalesce (Sales."Sales Office - Key", 'Default')
               AND Map.SALES_GROUP        = Coalesce (Sales."Sales Group - Key", 'Default')
               AND Map.COUNTRY            = Coalesce (Sales."Sold-to Party Country - Key", Sales."Country (Ship-to) Sales Order - Key")

            LEFT JOIN {{ ref('sum_dim_items') }} AS Items
                ON Items."Item" = Sales."Material - Key"

              -- Build filter for customers who were transferred to Bose Corp for Portable purchases
              LEFT JOIN {{ ref('stg_sap_portable_customer_filter') }} AS TransferredCustomers
                ON TransferredCustomers."SAP Id" = Sales."Sold-To Party - Key"
               AND Items."Product Market" = 'Portable'
       WHERE 
             -- filter out just the customers who were transferred AND bought portable
             TransferredCustomers."SAP Id" IS NULL
     )

SELECT 
       Sales."Id"                                                 AS "Id",
       Sales."Transaction"                                        AS "Transaction",
       Sales."Created On Date"                                    AS "Created On Date",
       Sales."Transaction Date"                                   AS "Transaction Date",
       Sales."Transaction Date"                                   AS "Posting Date",
       Sales."Subsidiary Id"                                      AS "Subsidiary Id",
       Sales."Planning Region Id"                                 AS "Planning Region Id",
       Sales."Non-Pro Channel"                                    AS "Non-Pro Channel",
       Sales."Customer Id"                                        AS "Customer Id",
       Sales."Transaction Salesperson Id"                         AS "Transaction Salesperson Id",
       Sales."Transaction Partner Id"                             AS "Transaction Partner Id",
       Sales."Transaction Owner Id"                               AS "Transaction Owner Id",
       Locations."ID"                   					      AS "Inventory Location Id",
       Sales."Customer PO Number" 					              AS "Customer PO Number",
       NULL 											          AS "Memo",
       NULL 											          AS "Due Date",
       Sales."Reversal"                                           AS "Reversal",
       NULL 											          AS "Reversal Id",
       NULL 											          AS "Reversal Date",
       NULL                                                       AS "Voided",
       NULL 											          AS "Payment Terms Id",
       NULL                                                       AS "Payment Terms",
       NULL                                                       AS "Last Modified Date and Time",
       Sales."Record Type"                                        AS "Record Type",
       Sales."Status Key"                                         AS "Status Key",
       Sales."Posting Period Id"                                  AS "Posting Period Id",
       NULL                                                       AS "Source Transaction Id",
       Sales."Source Transaction"                                 AS "Source Transaction",
       Sales."Transaction" 
        || '.' 
        || Sales."Billing Item"                                   AS "Line Key",
       Sales."Line Sequence Number"                               AS "Line Sequence Number",
       Sales."Line Closed Status"                                 AS "Line Closed Status",
       Sales."Class Id"                                           AS "Class Id",
       'INCOME'                                                   AS "Transaction Line Account Type",
       578                                                        AS "Account Id", // gross trade account
       Sales."Posting"                                            AS "Posting",
       Sales."Transaction Currency"                               AS "Transaction Currency",
       Sales."Exchange Rate to Local Currency"                    AS "Exchange Rate to Local Currency",
       Sales."Consolidated Rate Key"                              AS "Consolidated Rate Key",
       Sales."Item Id"                                            AS "Item Id",
       Sales."Item Type"                                          AS "Item Type",
       Sales."Kit Component"                                      AS "Kit Component",
       Sales."Parent Kit Line Id"                                 AS "Parent Kit Line Id",
       'Yes'                                                      AS "Fulfillable Item",
       Sales."Quantity"                                           AS "Quantity",
       Sales."Rate Amount (TC)"                                   AS "Rate Amount (TC)",
       Sales."Rate Percent"                                       AS "Rate Percent",
       Sales."Net Management Sales Local"                         AS "Amount (TC)",
       Sales."Net Management Sales Local"                         AS "Net Amount (TC)",
       Sales."Net Management Sales USD Actual"                    AS "Amount (LC)",
       Sales."Net Management Sales USD Actual"                    AS "Net Amount (LC)",
       CASE
            WHEN Sales."Net Management Sales USD Actual" < 0
            THEN Abs (Sales."Net Management Sales USD Actual")
            ELSE NULL
        END                                                       AS "Debit (LC)",
       CASE WHEN Sales."Net Management Sales USD Actual" > 0
            THEN Sales."Net Management Sales USD Actual"
            ELSE NULL
        END                                                       AS "Credit (LC)"
  FROM Sales

        LEFT JOIN {{ ref('sum_dim_locations') }} AS Locations
          ON Locations."Location" = Sales."Plant - Key"

UNION ALL 

SELECT 
       Sales."Id"                                                 AS "Id",
       Sales."Transaction"                                        AS "Transaction",
       Sales."Created On Date"                                    AS "Created On Date",
       Sales."Transaction Date"                                   AS "Transaction Date",
       Sales."Transaction Date"                                   AS "Posting Date",
       Sales."Subsidiary Id"                                      AS "Subsidiary Id",
       Sales."Planning Region Id"                                 AS "Planning Region Id",
       Sales."Non-Pro Channel"                                    AS "Non-Pro Channel",
       Sales."Customer Id"                                        AS "Customer Id",
       Sales."Transaction Salesperson Id"                         AS "Transaction Salesperson Id",
       Sales."Transaction Partner Id"                             AS "Transaction Partner Id",
       Sales."Transaction Owner Id"                               AS "Transaction Owner Id",
       NULL                                                       AS "Inventory Location Id",
       Sales."Customer PO Number"                                 AS "Customer PO Number",
       NULL                                                       AS "Memo",
       NULL                                                       AS "Due Date",
       Sales."Reversal"                                           AS "Reversal",
       NULL                                                       AS "Reversal Id",
       NULL                                                       AS "Reversal Date",
       NULL                                                       AS "Voided",
       NULL                                                       AS "Payment Terms Id",
       NULL                                                       AS "Payment Terms",
       NULL                                                       AS "Last Modified Date and Time",
       Sales."Record Type"                                        AS "Record Type",
       Sales."Status Key"                                         AS "Status Key",
       Sales."Posting Period Id"                                  AS "Posting Period Id",
       NULL                                                       AS "Source Transaction Id",
       Sales."Source Transaction"                                 AS "Source Transaction",
       Sales."Transaction" || '.0'                                AS "Line Key",
       0                                                          AS "Line Sequence Number",
       Sales."Line Closed Status"                                 AS "Line Closed Status",
       NULL                                                       AS "Class Id",
       NULL                                                       AS "Transaction Line Account Type",
       1297                                                       AS "Account Id", // trade sales freight account
       Sales."Posting"                                            AS "Posting",
       Sales."Transaction Currency"                               AS "Transaction Currency",
       Sales."Exchange Rate to Local Currency"                    AS "Exchange Rate to Local Currency",
       Sales."Consolidated Rate Key"                              AS "Consolidated Rate Key",
       ShippingConditions.ID                                      AS "Item Id",
       ShippingConditions."Type"                                  AS "Item Type",
       Sales."Kit Component"                                      AS "Kit Component",
       Sales."Parent Kit Line Id"                                 AS "Parent Kit Line Id",
       'No'                                                       AS "Fulfillable Item",
       1                                                          AS "Quantity",
       Sales."Rate Amount (TC)"                                   AS "Rate Amount (TC)",
       Sales."Rate Percent"                                       AS "Rate Percent",
       Sum (Sales."Freight Local")                                AS "Amount (TC)",
       Sum (Sales."Freight Local")                                AS "Net Amount (TC)",
       Sum (Sales."Freight USD Actual")                           AS "Amount (LC)",
       Sum (Sales."Freight USD Actual")                           AS "Net Amount (LC)",
       Sum (
            CASE
                 WHEN Sales."Freight USD Actual" < 0
                 THEN Abs (Sales."Freight USD Actual")
                 ELSE NULL
             END
       )                                                          AS "Debit (LC)",
       Sum (
            CASE WHEN Sales."Freight USD Actual" > 0
                 THEN Sales."Freight USD Actual"
                 ELSE NULL
             END
       )                                                          AS "Credit (LC)"
  FROM Sales

        LEFT JOIN {{ ref('sum_dim_items') }} AS ShippingConditions
          ON ShippingConditions."Item" = Sales."Shipping Conditions - Text"
         AND ShippingConditions."Type" = 'ShipItem'

 WHERE
       Coalesce (Sales."Freight Local", 0) <> 0
 GROUP BY
       Sales."Id",
       Sales."Transaction",
       Sales."Created On Date",
       Sales."Transaction Date",
       Sales."Subsidiary Id",
       Sales."Planning Region Id",
       Sales."Non-Pro Channel",
       Sales."Customer Id",
       Sales."Transaction Salesperson Id",
       Sales."Transaction Partner Id",
       Sales."Transaction Owner Id",
       Sales."Customer PO Number",
       Sales."Reversal",
       Sales."Record Type",
       Sales."Status Key",
       Sales."Posting",
       Sales."Posting Period Id",
       Sales."Source Transaction",
       Sales."Line Sequence Number",
       Sales."Line Closed Status",
       Sales."Transaction Currency",
       Sales."Exchange Rate to Local Currency",
       Sales."Consolidated Rate Key",
       ShippingConditions.ID,
       ShippingConditions."Type",
       Sales."Kit Component",
       Sales."Parent Kit Line Id",
       Sales."Rate Amount (TC)",
       Sales."Rate Percent"