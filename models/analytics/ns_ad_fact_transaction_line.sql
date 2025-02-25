{{config(enabled=true)}}

WITH source AS (
    SELECT 
        l."Accounting Line Type"
        ,l."Actual Ship Date"
        ,l."Allocation Alert"
        ,l."Assembly Component"
        ,l."Bill Variance Status"
        ,l."Blended Cost"
        ,l."Class"
        ,l."Cleared"
        ,l."Close Date"
        ,l."Commitment Firm"
        ,l."Cost Estimate"
        ,l."Cost Estimate Rate"
        ,l."Cost Estimate Type"
        ,l."Created From"
        ,l."Credit Foreign Amount"
        ,l."CSEG BPRO Region"
        ,l."Days Late"
        ,l."Debit Foreign Amount"
        --,CASE
        --    WHEN l."PreCog Delta Version" = t."Precog Delta Version Transaction"  THEN FALSE 
        --    ELSE TRUE 
        --END AS "Deleted"
        ,l."Department"
        ,l."Document Number"
        ,l."Do Not Display Line"
        ,l."Eliminate"
        ,l."Entity"
        ,l."Estimated Gross Profit"
        ,l."Estimated Gross Profit Percentage"
        ,l."Exclude From Predictive Risk"
        ,l."Expected Receipt Date"
        ,l."MHI BP Expected Delivery Ship Date" AS "Expected Delivery Date"
        ,l."Expected Ship Date"
        ,l."Foreign Amount"
        ,l."Foreign Amount Paid"
        ,l."Foreign Amount Unpaid"
        ,l."Foreign Payment Amount Unused"
        ,l."Foreign Payment Amount Used"
        ,l."Fulfillable"
        ,l."FX Amount Linked"
        ,l."Has Fulfillable Items"
        ,l."ID"
        ,l."Inventory Location"
        ,l."Inventory Reporting Location"
        ,l."Inventory Subsidiary"
        ,l."Is Allocate Firm Inventory Only"
        ,l."Is Billable"
        ,l."Is BOM Revision Component"
        ,l."Is Closed"
        ,l."Is COGS"
        ,l."Is Custom GL Line"
        ,l."Is Freeze Firm Allocation"
        ,l."Is Fully Shipped"
        ,l."Is FX Variance"
        ,l."Is Inventory Affecting"
        ,l."Item"
        ,l."Item Source"
        ,l."Item Type"
        ,l."Kit Component"
        ,l."Kit Member Of"
        ,l."Landed Cost Category"
        ,l."Landed Cost Per Line"
        ,l."Line Last Modified Date"
        ,l."Line Sequence Number"
        ,l."Location"
        ,l."Main Line"
        ,l."Match Bill to Receipt"
        ,l."Memo"
        ,l."Net Amount"
        ,l."Old Commitment Firm"
        ,l."Order Allocation Strategy"
        ,l."MHI BP Order Change Reason" AS "Order Change Reason"
        ,l."Order Priority"
        ,l."Payment Method"
        ,t."Posting Period"
        ,l."PreCog Delta Key"
        ,l."PreCog Delta Version"
        ,l."Price"
        ,l."Processed By Revenue Commit"
        ,l."Quantity"
        ,l."Quantity Allocated"
        ,l."Quantity Backordered"
        ,l."Quantity Billed"
        ,l."Quantity Committed"
        ,l."Quantity Demand Allocated"
        ,l."Quantity on Shipments"
        ,l."Quantity Packed"
        ,l."Quantity Picked"
        ,l."Quantity Rejected"
        ,l."Quantity Ship Receive"
        ,l."Rate"
        ,l."Rate Amount"
        ,l."Rate Percent"
        ,l."Requested Date"
        ,l."Subsidiary"
        ,l."Tax Line"
        ,l."Transaction"
        ,CONCAT(l."Transaction",'.',l."ID") AS "Transaction.Transaction Line"
        ,l."Transaction Discount"
        ,l."Transaction Line PreCog Key"
        ,l."Transaction Line Type"
        ,l."Transfer Order Item Line ID"
        ,l."Unique Key"
        ,l."Units"
        ,e."Current Rate"
        ,e."Average Rate"
    FROM {{ ref('stg_ns_ad_transaction_line') }} l
    LEFT JOIN {{ ref('ns_ad_fact_transaction') }} t 
        ON l."Transaction" = t."Precog Delta Key Transaction"
    LEFT JOIN {{ ref('ns_ad_dim_exchange_rate') }} e ON l."Subsidiary" = e."From Subsidiary"
        AND t."Posting Period" = e."Posting Period"
),

group_by AS (
    SELECT *
    FROM source
    GROUP BY ALL
),

dupe_filter AS (
    SELECT *
    FROM (
        SELECT
            *
            ,ROW_NUMBER() OVER (PARTITION BY "Transaction", "Line Sequence Number" ORDER BY "Transaction", "Line Sequence Number", "Line Last Modified Date" DESC) AS "Line Sequence Number Count"
        FROM group_by
    ) AS tbl
    WHERE "Line Sequence Number Count" = 1
),

deleted_transaction_line_filtering AS (
    SELECT *
    FROM dupe_filter tbl1
    LEFT JOIN {{ref('ns_fact_transaction_lines_deleted')}} tbl2 ON tbl1."Transaction" = tbl2."Transaction ID"
    WHERE "Line Sequence Number" <= "Max Line Sequence Number" OR "Max Line Sequence Number" IS NULL
)

SELECT *
FROM deleted_transaction_line_filtering
ORDER BY "Transaction","Line Sequence Number"