{{ config(
  enabled=true
) }}

WITH invoice_summary as (
    SELECT
        "Invoice Number"
        ,MIN("User ID") as "User ID"
        ,MIN("Sale Date") as "Sale Date"
        ,CASE
            WHEN MIN("Previous Sale Date") IS NOT NULL
            THEN MIN("Previous Sale Date")
            ELSE NULL
        END as "Previous Sale Date"
        ,ROUND(SUM("Total Revenue"), 2) as "Visit Revenue"
        ,SUM("Sale Price") as "Visit List Price"
        ,SUM("Discount") as "Visit Discount"
        ,SUM("Total Sales (Pre-Tax)") as "Visit Sales"
        ,COUNT("Invoice Item ID") as "Invoice Lines"
        ,COUNT(CASE
            WHEN "Item Type Code" = 'Service'
            THEN 1
            ELSE NULL
        END) as "Services Sold"
        ,COUNT(CASE
            WHEN "Item Type Code" = 'Product'
            THEN 1
            ELSE NULL
        END) as "Products Sold"
        ,COUNT(CASE
            WHEN "Item Type Code" = 'Package'
            THEN 1
            ELSE NULL
        END) as "Packages Sold"
        ,COUNT(CASE
            WHEN "Item Type Code" = 'Membership'
            THEN 1
            ELSE NULL
        END) as "Membership Sold"
        ,COUNT(CASE
            WHEN "Item Type Code" = 'Prepaid/ Gift Card'
            THEN 1
            ELSE NULL
        END) as "Prepaid/Gift Card Sold"
        ,CASE
            WHEN SUM("Sale Price") > 0 
            THEN 1
            ELSE 0
        END as "Is Paid Visit"

    --FROM "SKS_DB"."SKS_ANALYTICS"."FACT_INVOICEITEM"
    FROM {{ref('rpt_invoice_item')}}
    WHERE "Sale Price" >= 0 AND "Invoice Status" = 4
    GROUP BY "Invoice Number"
)

,visit_rank as ( 
    SELECT 
        *
        ,RANK() 
            OVER(
                PARTITION BY "User ID" 
                ORDER BY "Sale Date" ASC
        ) as "Visit Number"
        ,CASE
            WHEN "Previous Sale Date" IS NOT NULL
            THEN DATEDIFF(Day, "Previous Sale Date", "Sale Date")
            ELSE NULL
        END as "Days Since Last Visit"

    FROM invoice_summary
)

,paid_visit as (
    SELECT 
        *
        ,RANK() 
            OVER(
                PARTITION BY "User ID" 
                ORDER BY "Sale Date" ASC
        ) as "Paid Service Visit Number"

    FROM invoice_summary
        WHERE "Visit List Price" > 0
        AND "Services Sold" > 0
)

,customer_retention as (
    SELECT *
    ,CASE  
        WHEN "Visit Number" = 1
            THEN 'New Client'
        WHEN "Days Since Last Visit" <= 180 AND "Days Since Last Visit" > 0
            THEN 'Retained'
        WHEN "Days Since Last Visit" > 180
            THEN 'Won Back'
        ELSE NULL
    END as "Client Status"

    FROM visit_rank
)

SELECT
    cr.*
    ,pv."Paid Service Visit Number"
FROM customer_retention cr
LEFT JOIN paid_visit pv ON pv."Invoice Number" = cr."Invoice Number"