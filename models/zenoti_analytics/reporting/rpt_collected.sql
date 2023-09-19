{{ config(
  enabled=true
) }}

WITH "Collected" AS (

    SELECT
    collections."Invoice ID" AS "Invoice ID"
    ,collections."Invoice Item ID" AS "Invoice Item ID"
    ,collections."Closed Date" AS "Invoice Closed Date"
    ,collections."Center ID" AS "Center ID"
    ,collections."Amount" AS "Amount"
    ,collections."Adjusted Amount" AS "Adjusted Amount"
    ,amounttypestatus."Status Display Value" AS "Amount Type"
    ,collections."Amount By Payment" AS "Amount By Payment"
    ,CASE
        WHEN itemtype."Item Type Value" = 6 THEN CASE
            WHEN giftcard."Is Gift Card" = TRUE THEN 'Gift Card'
            ELSE 'Pre-paid Card'
        END
        WHEN itemtype."Item Type Value" = -96 THEN CASE
            WHEN giftcard."Is Gift Card" = TRUE THEN 'Gift Card Refund'
            ELSE 'Pre-paid Card Refund'
        END
        ELSE itemtype."Item Type Code"
    END AS "New Item Type Code"
    ,CASE
        WHEN "New Item Type Code" IS NULL
            THEN amounttypestatus."Status Display Value"
        ELSE "New Item Type Code"
    END AS "Category"
    ,items."Item Code" AS "Item Code"
    ,items."Item Name" AS "Item Name"
    ,paymenttypestatus."Status Display Value" AS "Payment Type"

    FROM {{ref('fct_collections')}} AS collections
    LEFT JOIN {{ref('dim_amount_type_status')}} AS amounttypestatus 
        ON amounttypestatus."Status Code" = collections."Amount Type"
    LEFT JOIN {{ref('dim_payment_type_status')}} AS paymenttypestatus
        ON paymenttypestatus."Status Code" = collections."Payment Type"
    LEFT JOIN {{ref('dim_items')}} AS items
        ON items."Item ID" = collections."Item ID"
    LEFT JOIN {{ref('dim_item_type')}} AS itemtype
        ON itemtype."Item Type ID" = collections."Item Type ID"
    LEFT JOIN {{ref('dim_agent')}} AS agent
        ON agent."Agent ID" = collections."Paid By Agent ID"
    LEFT JOIN {{ref('dim_giftcards')}} AS giftcard
        ON giftcard."Gift Card ID" = collections."Gift Card ID"

    WHERE collections."Invoice Status" = 4
    AND collections."Amount" <> 0
    AND amounttypestatus."Status Display Value" NOT LIKE ('ToBeCollected%') 
    AND paymenttypestatus."Status Display Value" IS NOT NULL
    AND agent."Consider In Financials" NOT IN ('False', 'false')
    --- ADDED BY GSANTOS---
        /* AND coll."Invoice ID" IN (
        SELECT
            "INVOICEID"
        FROM BRD_RAW.BI_FACTINVOICEITEM
        WHERE
            ISREFUNDEDWID <> 56 -- ISREFUNDEDWID: 57 = FALSE, 56 = TRUE

    ) */
    --- The purpose of this it's because if this line of code will not consider the refunded collections on FCT_COLLECTED

)
,"Payments" AS (

    SELECT 
        "Invoice ID"
        ,"Invoice Item ID"
        ,"Invoice Closed Date"
        ,"Center ID"
        ,"Category"
        ,"Item Code"
        ,"Item Name"
        ,"Amount Type"
        ,"Payment Type"
        ,ROUND(SUM("Amount"),2) AS "Amount"
        ,ROUND(SUM("Adjusted Amount"),2) AS "Adjusted Amount"
        ,ROUND(SUM("Amount By Payment"),2) AS "Amount By Payment"

    FROM "Collected"

    GROUP BY
        "Invoice ID"
        ,"Invoice Item ID"
        ,"Invoice Closed Date"
        ,"Center ID"
        ,"Category"
        ,"Item Code"
        ,"Item Name"
        ,"Amount Type"
        ,"Payment Type"
)

SELECT * FROM "Payments"
ORDER BY "Invoice ID"