{{ config(
  enabled=true
) }}

WITH invoice_summary as (
    SELECT
        item."Sale Date" as "Sale Date"
        ,item."Center ID" as "Center ID"
        ,ROUND(SUM(item."Final Sale Price") - SUM(item."Taxes"), 2) as "Total Price (Without Tax)"
        ,SUM(item."Sale Price") as "Total List Price (Pre-Tax)"
        ,SUM(item."Discount") as "Total Discount"
        ,SUM(item."Total Revenue") as "Total Payments (Pre-Tax)"
        ,COUNT(item."Invoice Number") as "Invoices"
        ,COUNT(item."Invoice Item ID") as "Invoice Lines"
        ,COUNT(CASE
            WHEN item."Item Type Code" = 'Service'
            THEN 1
            ELSE NULL
        END) as "Services Sold"
        ,COUNT(CASE
            WHEN item."Item Type Code" = 'Product'
            THEN 1
            ELSE NULL
        END) as "Products Sold"
        ,COUNT(CASE
            WHEN item."Item Type Code" = 'Package'
            THEN 1
            ELSE NULL
        END) as "Packages Sold"
        ,COUNT(CASE
            WHEN item."Item Type Code" = 'Membership'
            THEN 1
            ELSE NULL
        END) as "Membership Sold"
        ,COUNT(CASE
            WHEN item."Item Type Code" = 'Prepaid/ Gift Card'
            THEN 1
            ELSE NULL
        END) as "Prepaid/Gift Card Sold"

    FROM {{ref('rpt_invoice_item_for_marketing')}} item
    WHERE item."Is Invalid Invoice" = 0 AND item."Void" = 0 AND item."Sale Price" >= 0
    GROUP BY item."Sale Date", item."Center ID"
)

SELECT * FROM invoice_summary