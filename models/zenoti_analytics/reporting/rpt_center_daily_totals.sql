{{ config ( 
    enabled=true
) }}

WITH revenue AS (
    SELECT
        "Invoice Closed Date"
        ,"Category"
        ,"Center ID"
        ,COUNT(DISTINCT "Invoice ID") AS "Unique Visits"

---------- PAYMENTS

    {% set purchase_categories = ['Service', 'Product', 'Membership', 'Package', 'Day Package', 'EnvironmentalFee', 'Gift Card', 'PrePaid Card'] %}
    {% for purchase_category in purchase_categories %}
        ,SUM(
            CASE
                WHEN "Category" = '{{purchase_category}}'
                    AND "Payment Type" IN ('Cash', 'Card', 'Custom', 'Check')
                THEN "Amount"
                ELSE 0
            END
        ) as "{{purchase_category}} Revenue Payments"
    {% endfor %}

---------- REFUNDS

    {% set refund_categories = ['Service Refund', 'Product Refund', 'Membership Refund', 'Package Refund', 'Day Package Refund', 'Gift Card Refund', 'PrePaid Card Refund'] %}
    {% for refund_category in refund_categories %}
        ,SUM(
            CASE
                WHEN "Category" = '{{refund_category}}'
                    AND "Payment Type" IN ('Cash', 'Card', 'Custom', 'Check')
                THEN "Amount"
                ELSE 0
            END
        ) as "{{refund_category}}s"
    {% endfor %}

---------- REDEMPTIONS

    {% set redemp_categories = ['Service', 'Product', 'Membership', 'Package', 'Day Package', 'Gift Card', 'PrePaid Card'] %}
    {% for redemp_category in redemp_categories %}
        ,SUM(
            CASE
                WHEN "Category" = '{{redemp_category}}'
                    AND "Payment Type" NOT IN ('Cash', 'Card', 'Custom', 'Check')
                THEN "Amount"
                ELSE 0
            END
        ) as "{{redemp_category}} Redemptions"
    {% endfor %}
    
    FROM {{ ref('rpt_collected') }}
    GROUP BY
        "Invoice Closed Date"
        ,"Category"
        ,"Center ID"
)

/*
,quantity AS (
    SELECT
        "Invoice Closed Date" as "Invoice Closed Date"
        ,"Center WID" as "Center WID"
        ,"Item Type Code"
        ,COUNT(DISTINCT "Invoice ID") as "Unique Visits"

---------- PURCHASE QUANTITY

    {% set purchase_quantities = ['Service', 'Product', 'Membership', 'Package', 'Day Package', 'Gift Card', 'PrePaid Card'] %}
    {% for purchase_quantity in purchase_quantities %}
        ,SUM(
            CASE
                WHEN "Item Type Code" = '{{purchase_quantity}}'
                THEN "Quantity"
                ELSE 0
            END
        ) as "{{purchase_quantity}} Quantity"
    {% endfor %}

---------- REFUND QUANTITY

    {% set refund_quantities = ['Service Refund', 'Product Refund', 'Membership Refund', 'Package Refund', 'Day Package Refund', 'Gift Card Refund', 'PrePaid Card Refund'] %}
    {% for refund_quantity in refund_quantities %}
        ,SUM(
            CASE
                WHEN "Item Type Code" = '{{refund_quantity}}'
                THEN "Quantity"
                ELSE 0
            END
        ) as "{{refund_quantity}} Quantity"
    {% endfor %}

    FROM {{ ref('rpt_invoice_item') }}
        GROUP BY
            "Invoice Closed Date"
            ,"Center WID" 
            ,"Item Type Code"           
)
*/

SELECT 
    revenue."Invoice Closed Date"
    ,revenue."Center ID"
    ,revenue."Category"
    ,revenue."Unique Visits"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'Service' THEN revenue."Service Revenue Payments"
    --    ELSE 0
    --END AS "Service Revenue Payments"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'Product' THEN revenue."Product Revenue Payments"
    --    ELSE 0
    --END AS "Product Revenue Payments"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'Membership' THEN revenue."Membership Revenue Payments"
    --    ELSE 0
    --END AS "Membership Revenue Payments"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'Package' THEN revenue."Package Revenue Payments"
    --    ELSE 0
    --END AS "Package Revenue Payments"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'Day Package' THEN revenue."Day Package Revenue Payments"
    --    ELSE 0
    --END AS "Day Package Revenue Payments"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'EnvironmentalFee' THEN revenue."EnvironmentalFee Revenue Payments"
    --    ELSE 0
    --END AS "Environmental Fee"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'Gift Card' THEN revenue."Gift Card Revenue Payments"
    --    ELSE 0
    --END AS "Gift Card Revenue Payments"
    --,CASE
    --    WHEN quantity."Item Type Code" = 'PrePaid Card' THEN revenue."PrePaid Card Revenue Payments"
    --    ELSE 0
    --END AS "PrePaid Card Revenue Payments"
    ,revenue."Service Refunds"
    ,revenue."Product Refunds"
    ,revenue."Membership Refunds"
    ,revenue."Package Refunds"
    ,revenue."Day Package Refunds"
    ,revenue."Gift Card Refunds"
    ,revenue."PrePaid Card Refunds"
    ,revenue."Service Redemptions"
    ,revenue."Product Redemptions"
    ,revenue."Membership Redemptions"
    ,revenue."Package Redemptions"
    ,revenue."Day Package Redemptions"
    ,revenue."Gift Card Redemptions"
    ,revenue."PrePaid Card Redemptions"
    --,quantity."Service Quantity"
    --,quantity."Product Quantity"
    --,quantity."Membership Quantity"
    --,quantity."Package Quantity"
    --,quantity."Day Package Quantity"
    --,quantity."Gift Card Quantity"
    --,quantity."PrePaid Card Quantity"
    --,quantity."Service Refund Quantity"
    --,quantity."Product Refund Quantity"
    --,quantity."Membership Refund Quantity"
    --,quantity."Package Refund Quantity"
    --,quantity."Day Package Refund Quantity"
    --,quantity."Gift Card Refund Quantity"
    --,quantity."PrePaid Card Refund Quantity"

FROM revenue
    --LEFT JOIN quantity ON revenue."Invoice Closed Date" = quantity."Invoice Closed Date"
        --AND revenue."Center WID" = quantity."Center WID"
ORDER BY "Center ID", "Invoice Closed Date"