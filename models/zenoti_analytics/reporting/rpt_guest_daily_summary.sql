{{ config(
  enabled=true
) }}

WITH invoice_summary as (
    SELECT
        "Sale Date" as "Sale Date"
        ,"User ID" as "User ID"
        ,CASE
            WHEN MIN("Previous Sale Date") IS NOT NULL
            THEN MIN("Previous Sale Date")
            ELSE NULL
        END as "Previous Sale Date"
        ,ROUND(SUM("Final Sale Price") - SUM("Taxes"), 2) as "Visit Price (Without Tax)"
        ,SUM("Sale Price") as "Visit List Price (Pre-Tax)"
        ,SUM("Discount") as "Visit Discount"
        ,SUM("Total Revenue") as "Visit Payments (Pre-Tax)"
        ,COUNT("Invoice Number") as "Invoices"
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

    --FROM "SKS_DB"."SKS_ANALYTICS"."FACT_INVOICEITEM_FOR_MARKETING"
    FROM {{ref('rpt_invoice_item_for_marketing')}}
    WHERE "Is Invalid Invoice" = 0 AND "Void" = 0 AND "Sale Price" >= 0
    GROUP BY "Sale Date", "User ID"
)

,visit_rank as (
    SELECT 
        *
        ,LAG("Sale Date", 1) 
            OVER(
                PARTITION BY "User ID" 
                ORDER BY "Sale Date" ASC
        ) as "Last Visit"
        ,RANK() 
            OVER(
                PARTITION BY "User ID" 
                ORDER BY "Sale Date" ASC
        ) as "Visit Number"
        ,CASE 
            WHEN "Is Paid Visit" = 1
            THEN RANK() 
            OVER(
                PARTITION BY "User ID"
                ORDER BY "Sale Date" ASC
            ) 
            ELSE NULL
        END as "Paid Visit Number"
        ,CASE
            WHEN "Previous Sale Date" IS NOT NULL
            THEN DATEDIFF(Day, "Previous Sale Date", "Sale Date")
            ELSE NULL
        END as "Days Since Last Visit"

    FROM invoice_summary
)

,customer_retention as (
    SELECT 
        *
        ,CASE  
            WHEN "Days Since Last Visit" IS NULL OR "Days Since Last Visit" = 0
                THEN 'New Client'
            WHEN "Days Since Last Visit" <= 180 AND "Days Since Last Visit" > 0
                THEN 'Retained'
            WHEN "Days Since Last Visit" > 180
                THEN 'Won Back'
            ELSE NULL
        END as "Client Status"

    FROM visit_rank
)

SELECT * FROM customer_retention