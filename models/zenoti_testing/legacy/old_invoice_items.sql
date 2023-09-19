{{ config ( 
    enabled=false
) }}

/*
 *  Individual invoice line items query
 */

WITH collected AS 
(
    SELECT
        collections."Invoice Item ID"
        ,MAX(collections."Invoice ID") AS "Invoice ID"
        ,MAX(collections."User ID") AS "User ID"
        ,MAX(collections."Center ID") AS "Center WID"
        ,MAX(collections."Gift Card ID") AS "Gift Card ID"
        ,MAX(collections."Sale Date") AS "Max Sale Date"
        ,MAX(collections."Closed Date") AS "Closed Date"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' OR (collections."Amount Type") = 'TaxCollected' THEN (collections."Amount")
                ELSE 0
            END) AS "Item Total With Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' THEN (collections."Amount")
                ELSE 0
            END) AS "Item Total Without Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' OR (collections."Amount Type") = 'TaxCollected' THEN (collections."Adjusted Amount")
                ELSE 0
            END) AS "Adjusted Item Total With Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' THEN (collections."Adjusted Amount")
                ELSE 0
            END) AS "Adjusted Item Total Without Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'TaxCollected' THEN (collections."Amount")
                ELSE 0
            END) AS "Item Tax Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'Cash' THEN (collections."Amount")
                ELSE 0
            END) AS "Cash Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'Card' THEN (collections."Amount")
                ELSE 0
            END) AS "Card Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'Check' THEN (collections."Amount")
                ELSE 0
            END) AS "Cheque Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'Custom' THEN (collections."Amount")
                ELSE 0
            END) AS "Custom Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'GC' THEN (collections."Amount")
                ELSE 0
            END) AS "GC Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'PPC' THEN (collections."Amount")
                ELSE 0
            END) AS "PPC Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'Packageusage' THEN (collections."Amount")
                ELSE 0
            END) AS "Package Usage Payment Collected"
        ,SUM(
            CASE
                WHEN (collections."Payment Type") = 'Membershipusage' THEN (collections."Amount")
                ELSE 0
            END) AS "Membership Usage Payment Collected"

    FROM {{ ref('fct_collections')}} AS collections

    WHERE collections."Invoice Item ID" IS NOT NULL

    GROUP BY "Invoice Item ID"

), invitems AS (

    SELECT 
        invoiceitem."Invoice ID"
        ,invoiceitem."Invoice Number"
        ,invoiceitem."Invoice Item ID"
        ,invoiceitem."Sale Date" AS "Sale Date"
        ,invoiceitem."Invoice Status" AS "Invoice Status"
        -- ADD THE MISSING COLUMNS THAT JASON WAS USING TO FILTER HIS MEMBERSHIPS DEFERRED REVENUE QUERY
        ,invoiceitem."Is Invalid Invoice"
        ,invoiceitem."Is Refund"
        ,invoiceitem."Refund Quantity"
        -- ADD THE MISSING COLUMNS THAT JASON WAS USING TO FILTER HIS GF AGING SALES QUERY
        ,invoiceitem."Is Payment Received ID"
        -- Continuing the original Hunter's query
        ,invoicestatus."Status Display Value" AS "Invoice Status Name"
        ,collected."Closed Date" AS "Invoice Closed Date"
        ,invoiceitem."Center ID" AS "Center ID"
        -- ADD THIS COLUMNS, BECAUSE IT'S NEEDED TO DO THE KEY INDICATOR TREND REPORT
        ,invoiceitem."Usage Type" AS "Usage Type"
        ,invoiceitem."Sale Price" AS "Sale Price"
        ,invoiceitem."Final Sale Price" AS "Final Sale Price"
        ,invoiceitem."Taxes" AS "Taxes"
        ,invoiceitem."GC Payment" AS "GC Payment"
        ,invoiceitem."Prepaid Card Payment" AS "Prepaid Card Payment"
        ,CASE
            WHEN (SIGN(collected."Item Total With Tax")) = -1 OR (SIGN(collected."Item Total Without Tax")) = -1 THEN ((invoiceitem."Quantity") * -1)
            ELSE invoiceitem."Quantity"
        END AS "Quantity"
        ,collected."User ID" ---column added to get the numbers of total customers in revenue/units report
        ,collected."Item Total With Tax"
        ,collected."Item Total Without Tax"
        ,collected."Item Tax Collected"
        ,collected."Adjusted Item Total With Tax"
        ,collected."Adjusted Item Total Without Tax"
        ,collected."Cash Payment Collected"
        ,collected."Card Payment Collected"
        ,collected."Cheque Payment Collected"
        ,collected."Custom Payment Collected"
        ,collected."GC Payment Collected"
        ,collected."PPC Payment Collected"
        ,collected."Package Usage Payment Collected"
        ,collected."Membership Usage Payment Collected"
        --,collected."Category" AS "Item Type Code"
        --,collected."Item Code"
        ,invoiceitem."Item Type ID" ----- Column Added o construct the KPI trend report----
        ,items."Item ID" AS "Item ID"
        ,items."Item Name" AS "Item Name"
        ,products."Product ID" AS "Product ID"
        ,products."Product Name" AS "Product Name"
        ,products."Category Name" AS "Product Category Name"
        ,services."Service ID" AS "Service ID"
        ,services."Service Name" AS "Service Name"
        ,services."Category Name" AS "Service Category Name"

    FROM {{ ref('fct_invoice_item')}} AS invoiceitem
    LEFT JOIN collected AS collected ON collected."Invoice Item ID" = invoiceitem."Invoice Item ID"
    LEFT JOIN {{ ref('dim_items') }} AS items ON items."Item ID" = invoiceitem."Item ID"
    LEFT JOIN {{ ref('dim_product') }} AS products ON products."Product ID" = invoiceitem."Product ID"
    LEFT JOIN {{ ref('dim_service') }} AS services ON services."Service ID" = invoiceitem."Service ID"
    LEFT JOIN {{ ref('dim_invoice_status') }} AS invoicestatus ON invoicestatus."Status Value" = invoiceitem."Invoice Status"

    ORDER BY invoiceitem."Invoice ID", invoiceitem."Invoice Item ID"
)

SELECT * FROM invitems
--WHERE "Cash Payment Collected" > 0 AND "Card Payment Collected" > 0
ORDER BY invitems."Invoice ID", invitems."Invoice Item ID"