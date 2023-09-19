/*
 *  Invoice header query designed as a one stop shop for consolidated invoice data
 */

{{ config(
  enabled=true
) }}

WITH "Invoice Headers" AS (
    SELECT 
        collections."Invoice ID"
        ,MAX(collections."Invoice Number") AS "Invoice Number"
        ,MAX(collections."User ID") AS "User ID"
        ,MAX(collections."Center ID") AS "Center ID"
        ,MAX(collections."Sale Date") AS "Max Sale Date"
        ,MAX(collections."Closed Date") AS "Closed Date"
        ,MAX(invoicestatus."Status Code") AS "Invoice Status Code"
        ,MAX(invoicestatus."Status Value") AS "Invoice Status Value"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' OR (collections."Amount Type") = 'TaxCollected'  THEN (collections."Amount")
                ELSE 0
            END) AS "Total With Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' THEN (collections."Amount")
                ELSE 0
            END) AS "Total Without Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' OR (collections."Amount Type") = 'TaxCollected'  THEN (collections."Adjusted Amount")
                ELSE 0
            END) AS "Adjusted Total With Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'PaymentWithoutTax' THEN (collections."Adjusted Amount")
                ELSE 0
            END) AS "Adjusted Total Without Tax"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'TaxCollected' THEN (collections."Amount")
                ELSE 0
            END) AS "Tax Collected"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'EnvironmentalFee' THEN (collections."Amount")
                ELSE 0
            END) AS "Environmental Fee"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'Tips' AND collections."Payment Type" = 'Cash' THEN (collections."Amount")
                ELSE 0
            END) AS "Cash Tips"
        ,SUM(
            CASE
                WHEN (collections."Amount Type") = 'Tips' AND collections."Payment Type" <> 'Cash' THEN (collections."Amount")
                ELSE 0
            END) AS "Non-cash Tips"

    FROM {{ ref('fct_collections')}} AS collections
    LEFT JOIN {{ ref('rpt_invoice_item') }} AS invoiceitem ON invoiceitem."Invoice ID" = collections."Invoice ID"
    LEFT JOIN {{ ref('dim_invoice_status')  }} AS invoicestatus ON invoicestatus."Status Value" = collections."Invoice Status"

    GROUP BY collections."Invoice ID"
    ORDER BY collections."Invoice ID"
)

SELECT *
FROM "Invoice Headers"