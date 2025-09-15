{{ config(enabled=true) }}

WITH source AS (
    SELECT 
        t."Abbrevtype Transaction"          AS "Abbrev Type Transaction",
        t."Accountbasednumber Transaction"  AS "Account Based Number",
        t."Actualproductionenddate Transaction" AS "Actual Production End Date",
        t."Actualproductionstartdate Transaction" AS "Actual Production Start Date",
        t."Actualshipdate Transaction"      AS "Actual Ship Date",
        t."Approvalstatus Transaction"      AS "Approval Status",
        t."Balsegstatus Transaction"        AS "Balseg Status",
        t."Billingaddress Transaction"      AS "Billing Address",
        t."Billingstatus Transaction"       AS "Billing Status",
        t."Billofmaterials Transaction"     AS "Bill of Materials",
        t."Billofmaterialsrevision Transaction" AS "Bill of Materials Revision",
        t."Bulkprocsubmission Transaction"  AS "Bulk Proc Submission",
        t."Closedate Transaction"           AS "Close Date",
        t."Committed Transaction"           AS "Committed",
        t."Createdby Transaction"           AS "Created By",
        t."Createddate Transaction"         AS "Created Date",
        t."Cseg Bpro Region Transaction"    AS "Cset Bpro Region",
        t."Custbody Sps Date 037 Transaction" AS "Item Fulfillment Ship Date",
        t."Custbody Mhi Bp So Incoterms Transaction" AS "Incoterms",

        -- New fields from requirements
        t."Approval Process Id"             AS "Approval Process Id",
        t."Receipt Approval"                AS "Receipt Approval",
        t."Accrued Journal Entry Id"        AS "Accrued Journal Entry Id",
        t."Rebate Invoice Id"               AS "Rebate Invoice Id",

        t."Customform Transaction"          AS "Custom Form",
        t."Customtype Transaction"          AS "Custom Type",
        t."Currency Transaction"            AS "Currency",
        t."Daysopen Transaction"            AS "Days Open",
        t."Daysoverduesearch Transaction"   AS "Days Over Due Search",
        t."Duedate Transaction"             AS "Due Date",
        t."Email Transaction"               AS "Email",
        t."Employee Transaction"            AS "Employee",
        t."Enddate Transaction"             AS "End Date",
        t."Entity Transaction"              AS "Transaction Entity",
        t."Estgrossprofit Transaction"      AS "Est Gross Profit",
        t."Estgrossprofitpercent Transaction" AS "Est Gross Profit Percent",
        t."Exchangerate Transaction"        AS "Exchange Rate",
        t."Externalid Transaction"          AS "External ID",
        t."Firmed Transaction"              AS "Firmed",
        t."Foreignamountpaid Transaction"   AS "Foreign Amount Paid",
        t."Foreignamountunpaid Transaction" AS "Forein Amount Unpaid",
        t."Foreignpaymentamountunused Transaction" AS "Foreign Payment Amount Unused",
        t."Foreignpaymentamountused Transaction"   AS "Foreign Payment Amount Used",
        t."Foreigntotal Transaction"        AS "Foreign Total",
        t."ID Transaction",
        t."Includeinforecast Transaction"   AS "Include In Forecast",
        t."Incoterm Transaction"            AS "Incocompany term",
        t."Custbodyintegrationstatus Transaction" AS "Integration Status ID",
        i."Name"                            AS "Integration Status",
        t."Intercotransaction Transaction"  AS "Intercompany",
        t."Isactualprodenddateenteredmanually Transaction" AS "Is Actual Prod End Date Entered Manually",
        t."Isactualprodstartdateenteredmanually Transaction" AS "Is Actual Prod Start Date Entered Manually",
        t."Isfinchrg Transaction"           AS "Is Finance Charge",
        t."Isreversal Transaction"          AS "Is Reversal",
        t."Journaltype Transaction"         AS "Journal Type",
        t."Lastmodifiedby Transaction"      AS "Last Modified by",
        t."Lastmodifieddate Transaction"    AS "Last Modified Date",
        t."Leadsrc Transaction"             AS "Lead Source",
        t."Linkedtrackingnumberlist Transaction" AS "Linked Tracking Number List",
        t."Memo Transaction"                AS "Memo",
        t."Message Transaction"             AS "Message",
        t."Nextapprover Transaction"        AS "Next Approver",
        t."Nextbilldate Transaction"        AS "Next Bill Date",
        t."Nexus Transaction"               AS "Nexus",
        t."Number Transaction",
        t."Ordpicked Transaction"           AS "Oder Picked",
        t."Ordreceived Transaction"         AS "Order Received",
        t."Otherrefnum Transaction"         AS "Other Ref Number",
        t."Partner Transaction"             AS "Partner",
        t."Paymenthold Transaction"         AS "Payment Hold",
        t."Paymentlink Transaction"         AS "Payment Link",
        t."Paymentmethod Transaction"       AS "Payment Method",
        t."Paymentoption Transaction"       AS "Payment Option",
        t."Cseg Bpro Region Transaction"    AS "Planning Region",
        t."Posting Transaction",
        t."Postingperiod Transaction"       AS "Posting Period",
        t."Printedpickingticket Transaction" AS "Printed Picking Ticket",
        t."Recordtype Transaction"          AS "Record Type",
        t."Reversal Transaction"            AS "Reversal",
        t."Reversaldate Transaction"        AS "Reversal Date",
        t."Reversaldefer Transaction"       AS "Revresal Defer",
        t."Shipcarrier Transaction"         AS "Ship Carrier",
        t."Shipcomplete Transaction"        AS "Ship Complete",
        t."Shipdate Transaction"            AS "Ship Date",
        t."Shippingaddress Transaction"     AS "Shipping Address",
        t."Src Transaction"                 AS "Source",
        t."Startdate Transaction"           AS "Start Date",
        t."Status Transaction"              AS "Status",
        t."Terms Transaction"               AS "Terms Transaction",
        pt."Name"                           AS "Terms Name",
        t."Tobeprinted Transaction"         AS "To Be Printed",
        t."Totalcostestimate Transaction"   AS "Total Cost Estimate",
        t."Trackingnumberlist Transaction"  AS "Tracking Number List",
        t."Trandate Transaction"            AS "Transaction Date",
        t."Trandisplayname Transaction"     AS "Transaction Display Name",
        t."Tranid Transaction"              AS "Transaction ID",
        t."Transactionnumber Transaction"   AS "Transaction Number",
        t."Transferlocation Transaction"    AS "Transfer Location",
        t."Type Transaction"                AS "Type",
        t."Typebaseddocumentnumber Transaction" AS "Type Base Document Number",
        t."Useitemcostastransfercost Transaction" AS "Use Item Cost As Tranfer Cost",
        t."Userevenuearrangement Transaction" AS "User Revenue Arrangment",
        t."Visibletocustomer Transaction"   AS "Visible to Customer",
        t."Void Transaction"                AS "Void",
        t."Voided Transaction"              AS "Voided",
        t."Website Transaction"             AS "Website",

        -- Approval Process Stage from staging model
        ap."Approval Process Stage"         AS "Approval Process Stage",

        -- Deleted record handling
        d."Deleted Date",
        d."Record Type ID"                  AS "Deleted Record Type",
        d."Name"                            AS "Deleted Record Name",
        d."Record ID"                       AS "Deleted Record ID",
        CASE
            WHEN d."Name" = t."Trandisplayname Transaction" THEN TRUE 
            ELSE FALSE 
        END AS "Deleted"

    FROM {{ ref('stg_ns_ad_transaction') }} t
    LEFT JOIN {{ ref('ns_ad_fact_deleted_record') }} d
        ON t."ID Transaction" = d."Record ID"
       AND t."Recordtype Transaction" = d."Record Type ID"
    LEFT JOIN {{ ref('ns_ad_dim_term') }} pt
        ON t."Terms Transaction" = pt."ID"
    LEFT JOIN {{ ref('ns_ad_dim_custom_list_integration_statuses') }} i
        ON t."Custbodyintegrationstatus Transaction" = i."ID"
    LEFT JOIN {{ ref('stg_ns_customlist_bose_approval_process') }} ap
        ON t."Approval Process Id" = ap."Approval Process Id"
)

SELECT *
FROM source
GROUP BY ALL
