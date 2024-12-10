/*
 * The LineTotals cte requires that CRM_OPPORTUNITY_PRODUCTS does not have deleted lines (or that they're just filtered out)
 * 
 * This CTE is required to determine the true value of the opportunity lines.
 */
WITH LineTotals AS (
    SELECT 
        "Opportunity ID" AS "Opportunity Id"
        ,SUM("Reseller Price" * "Quantity" - Coalesce ("Manual Discount Amount" + ("Quantity" * "Volume Discount"), 0)) AS "Total"
    FROM {{ref('crm_opportunity_products')}}
    WHERE 
        "Quantity" <> 0
        AND "Quantity" IS NOT NULL
    GROUP BY "Opportunity ID"
)

/*
 * Opportunities with valid line items only.
 * Scaling factor applied to Estimated Value and Actual Value
 *
 * */
,OpportunitiesWithProducts AS (
    SELECT 
        Opportunities."Opportunity" AS "Opportunity Id"
        ,Opportunities."Topic" AS "Opportunity"
        ,Opportunities."Actual Close Date"::DATE AS "Actual Close Date"
        ,Opportunities."Actual Revenue" AS "Actual Revenue (TC)"
        ,Opportunities."Created By ID" AS "Created By Id"
        ,Opportunities."Created By Name" AS "Created By"
        ,Opportunities."Created On"::DATE AS "Date Created"
        ,COALESCE(Opportunities."Dealer Revenue",Opportunities."Estimated Revenue") AS "Estimated Revenue (TC)"
        ,Opportunities."Currency Name" AS "Currency"
        ,Opportunities."Owner ID" AS "Owner Id"
        ,Opportunities."Owner Name" AS "Owner"
        ,Opportunities."Territory ID" AS "Territory Id"
        ,Opportunities."Territory Name" AS "Territory"
        ,Opportunities."Potential Account ID" AS "Potential Customer Id"
        ,Opportunities."Potential Account Name" AS "Potential Customer"
        ,Opportunities."Distributor ID" AS "Distributor Id"
        ,Opportunities."Distributor Name" AS "Distributor"
        ,Opportunities."End User ID" AS "End User Id"
        ,Opportunities."End User Name" AS "End User"
        ,Opportunities."Estimated Close Date"::DATE AS "Estimated Close Date"
        ,Opportunities."Modified By ID"             AS "Modified By Id"
        ,Opportunities."Modified By Name"           AS "Modified By"
        ,Opportunities."Opportunity Stage"          AS "Opportunity Stage"
        ,Opportunities."Opportunity Type"           AS "Opportunity Type"
        ,Opportunities."Originating Lead ID"        AS "Originating Lead Id"
        ,Opportunities."Price List Name"            AS "Price Level"
        ,CASE Opportunities."Revenue"
            WHEN TRUE THEN 'Yes'
            ELSE 'No'
        END AS "System Calculated Revenue"
        ,Opportunities."Probability"  AS "Probability"   -- will be replaced with Probability (%)
        ,CASE Opportunities."Project Registration"
            WHEN TRUE THEN 'Yes'
            ELSE 'No'
        END AS "Project Registration"
        ,Opportunities."Revenue Type" AS "Revenue Type"
        ,Opportunities."SAP Order ID" AS "Sales Order Number"
        ,Opportunities."Status" AS "Status"
        ,Opportunities."Status Reason" AS "Status Reason"
        ,Opportunities."Discount Request Status" AS "Discount Request Status"
        ,Opportunities."Discount Approval Status" AS "Discount Approval Status"
        ,Opportunities."Technical Lead ID" AS "Technical Lead Id"
        ,Opportunities."Technical Lead Name" AS "Technical Lead"
        ,Opportunities."Vertical Name" AS "Vertical Name"
        ,Opportunities."Vertical Detail" AS "Vertical Detail"
        ,Opportunities."Actual Revenue" / NULLIF(LineTotals."Total", 0) AS "Actual Revenue Scaling Factor"
        ,COALESCE(Opportunities."Dealer Revenue", Opportunities."Estimated Revenue") / NULLIF(LineTotals."Total", 0) AS "Estimated Revenue Scaling Factor"
        ,COALESCE(Items."Item ID",'OPPORTUNITY DEFAULT') AS "Item"
        ,Lines."Write-In Product" AS "Write-in Product"
        ,Lines."Quantity" AS "Quantity"
        ,CASE Lines."Price Overridden"
            WHEN TRUE THEN 'Yes'
            ELSE 'No'
        END AS "Price Overridden"
        ,Lines."Currency Name" AS "Currency of Line"
        ,Lines."Reseller Price" * Lines."Quantity" AS "Amount Gross (TC)"
        ,COALESCE(Lines."Manual Discount Amount" + (Lines."Quantity" * Lines."Volume Discount"), 0) AS "Amount Discount (TC)"
        ,Lines."Reseller Price" * Lines."Quantity" - COALESCE(Lines."Manual Discount Amount" + (Lines."Quantity" * Lines."Volume Discount"), 0) AS "Amount Net (TC)"
        ,Lines."Discount Reason" AS "Discount Reasons"
        ,ROW_NUMBER () OVER (PARTITION BY Opportunities."Opportunity" ORDER BY Lines."Created On") AS "Row Number"
        ,'Opportunity Product' AS "Source"
    FROM {{ref('crm_opportunities')}} AS Opportunities
    INNER JOIN {{ref('crm_opportunity_products')}} AS Lines ON Lines."Opportunity ID" = Opportunities."Opportunity" AND Lines."Quantity" <> 0
    INNER JOIN LineTotals ON LineTotals."Opportunity Id" = Opportunities."Opportunity" AND LineTotals."Total" <> 0
    LEFT JOIN {{ref('crm_products')}} AS Products ON Products."Product" = Lines."Description ID"
    LEFT JOIN {{ref('ns_ad_dim_item')}} AS Items ON Items."External ID" = Products."Product Code"
)

/*
 * Opportunities without line items AND opportunities made up of invalid line items
 */
,OpportunitiesWithoutAndInvalidLineItems AS (
    SELECT 
        Opportunities."Opportunity" AS "Opportunity Id"
        ,Opportunities."Topic" AS "Opportunity"
        ,Opportunities."Actual Close Date"::DATE AS "Actual Close Date"
        ,Opportunities."Actual Revenue" AS "Actual Revenue (TC)"
        ,Opportunities."Created By ID" AS "Created By Id"
        ,Opportunities."Created By Name" AS "Created By"
        ,Opportunities."Created On"::DATE AS "Date Created"
        ,COALESCE(Opportunities."Dealer Revenue", Opportunities."Estimated Revenue") AS "Estimated Revenue (TC)"
        ,Opportunities."Currency Name" AS "Currency"
        ,Opportunities."Owner ID" AS "Owner Id"
        ,Opportunities."Owner Name" AS "Owner"
        ,Opportunities."Territory ID" AS "Territory Id"
        ,Opportunities."Territory Name" AS "Territory"
        ,Opportunities."Potential Account ID" AS "Potential Customer Id"
        ,Opportunities."Potential Account Name" AS "Potential Customer"
        ,Opportunities."Distributor ID" AS "Distributor Id"
        ,Opportunities."Distributor Name" AS "Distributor"
        ,Opportunities."End User ID" AS "End User Id"
        ,Opportunities."End User Name" AS "End User"
        ,Opportunities."Estimated Close Date"::DATE AS "Estimated Close Date"
        ,Opportunities."Modified By ID" AS "Modified By Id"
        ,Opportunities."Modified By Name" AS "Modified By"
        ,Opportunities."Opportunity Stage" AS "Opportunity Stage"
        ,Opportunities."Opportunity Type" AS "Opportunity Type"
        ,Opportunities."Originating Lead ID" AS "Originating Lead Id"
        ,Opportunities."Price List Name" AS "Price Level"
        ,CASE Opportunities."Revenue"
            WHEN TRUE THEN 'Yes'
            ELSE 'No'
        END AS "System Calculated Revenue"
        ,Opportunities."Probability Percentage" AS "Probability"    -- <<will be replaced with Probability (%)>> This has now been done
        ,CASE Opportunities."Project Registration"
            WHEN TRUE THEN 'Yes'
            ELSE 'No'
        END AS "Project Registration"
        ,Opportunities."Revenue Type" AS "Revenue Type"
        ,Opportunities."SAP Order ID" AS "Sales Order Number"
        ,Opportunities."Status" AS "Status"
        ,Opportunities."Status Reason" AS "Status Reason"
        ,Opportunities."Discount Request Status" AS "Discount Request Status"
        ,Opportunities."Discount Approval Status" AS "Discount Approval Status"
        ,Opportunities."Technical Lead ID" AS "Technical Lead Id"
        ,Opportunities."Technical Lead Name" AS "Technical Lead"
        ,Opportunities."Vertical Name" AS "Vertical Name"
        ,Opportunities."Vertical Detail" AS "Vertical Detail"
        ,Opportunities."Actual Revenue" / NULLIF(COALESCE(Opportunities."Dealer Revenue", Opportunities."Estimated Revenue"), 0) AS "Actual Revenue Scaling Factor"
        ,1 AS "Estimated Revenue Scaling Factor"
        ,'OPPORTUNITY DEFAULT' AS "Item"
        ,NULL AS "Write-in Product"
        ,1 AS "Quantity"
        ,'No' AS "Price Overridden"
        ,Opportunities."Currency Name" AS "Currency of Line"
        ,COALESCE(Opportunities."Dealer Revenue",Opportunities."Estimated Revenue") AS "Amount Gross (TC)"
        ,0 AS "Amount Discount (TC)"
        ,COALESCE(Opportunities."Dealer Revenue",Opportunities."Estimated Revenue") AS "Amount Net (TC)"
        ,NULL AS "Discount Reasons"
        ,1 AS "Row Number"
        ,'Opportunity Header' AS "Source"
    FROM {{ref('crm_opportunities')}} AS Opportunities
    LEFT JOIN OpportunitiesWithProducts ON OpportunitiesWithProducts."Opportunity Id" = Opportunities."Opportunity"
    WHERE OpportunitiesWithProducts."Opportunity Id" IS NULL
)

,OpportunitiesUnion AS (
    SELECT * 
    FROM OpportunitiesWithoutAndInvalidLineItems

    UNION ALL

    SELECT * 
    FROM OpportunitiesWithProducts
)

SELECT * 
FROM OpportunitiesUnion