{{ config(
  enabled=false
) }}

WITH "Inventory" AS (
    SELECT
        *
        ,CASE
            WHEN inv."Action Type" = 'PO' AND inv."COGS" <> NULL
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(In) PO Quantity"
        ,CASE
            WHEN inv."Action Type" = 'PO' AND inv."COGS" <> NULL
            THEN inv."Action Quantity" * inv."Delivered Price Per Unit"
            ELSE NULL
        END AS "(In) PO Value"
        ,CASE
            WHEN inv."Action Type" = 'Retail Refund' OR inv."Action Type" = 'CrossCenter Retail Refund'
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(In) Return Quantity"
        ,CASE
            WHEN inv."Action Type" = 'Retail Refund' OR inv."Action Type" = 'CrossCenter Retail Refund'
            THEN inv."Action Quantity" * inv."Delivered Price Per Unit"
            ELSE NULL
        END AS "(In) Return Value"
        ,CASE
            WHEN inv."Action Type" = 'Transfer - In' AND inv."COGS" <> NULL
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(In) Transfer Quantity"
        ,CASE
            WHEN inv."Action Type" = 'Transfer - In' AND inv."COGS" <> NULL
            THEN inv."Action Quantity" * inv."Delivered Price Per Unit"
            ELSE NULL
        END AS "(In) Transfer Value"
        ,CASE
            WHEN inv."Action Type" = 'Consumption' OR inv."Action Type" = 'Checkout'
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(Out) Consumption Quantity"
        ,CASE
            WHEN inv."Action Type" = 'Consumption' OR inv."Action Type" = 'Checkout'
            THEN inv."COGS"
            ELSE NULL
        END AS "(Out) Consumption Value"
        ,CASE
            WHEN inv."Action Type" = 'Transfer-Out' AND inv."Item Delivered Date" = NULL
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(Out) IT Quantity"
        ,CASE
            WHEN inv."Action Type" = 'Transfer-Out' AND inv."Item Delivered Date" = NULL
            THEN inv."Action Quantity" * inv."Delivered Price Per Unit"
            ELSE NULL
        END AS "(Out) IT Value"
        ,CASE
            WHEN inv."Action Type" = 'PO - Return'
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(Out) Return Quantity"
        ,CASE
            WHEN inv."Action Type" = 'PO - Return'
            THEN inv."Action Quantity" * inv."Delivered Price Per Unit"
            ELSE NULL
        END AS "(Out) Return Value"
        ,CASE
            WHEN inv."Action Type" = 'Sale'
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(Out) Sold Quantity"
        ,CASE
            WHEN inv."Action Type" = 'Sale'
            THEN inv."Action Quantity" * inv."Perpetual Average"
            ELSE NULL
        END AS "(Out) Sold Value"
        ,CASE
            WHEN inv."Action Type" = 'Transfer-Out' AND inv."Item Delivered Date" <> NULL
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(Out) Transfer Quantity"
        ,CASE
            WHEN inv."Action Type" = 'Transfer-Out' AND inv."Item Delivered Date" <> NULL
            THEN inv."Action Quantity" * inv."Delivered Price Per Unit"
            ELSE NULL
        END AS "(Out) Transfer Value"
        ,CASE
            WHEN inv."Action Type" = 'Audit' AND inv."Action Quantity" <> 0
            THEN inv."Action Quantity"
            ELSE NULL
        END AS "(I/O) Audit"
        ,TO_DATE(inv."Action Date") AS "Action Date"
    FROM {{ref('fct_inventory')}} inv
)

SELECT *
FROM "Inventory"