{{ config(
  enabled=true
) }}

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

    FROM {{ref('fct_collections')}} AS collections

    WHERE collections."Invoice Item ID" IS NOT NULL

    GROUP BY "Invoice Item ID"

),

invoices AS (

	SELECT
		fact."Fact Invoice Item ID"
		,fact."Invoice ID"
		,fact."Invoice Item ID"
		,fact."Invoice Number"
		,fact."Invoice Item PK"
		,fact."Center ID"
		,fact."User ID"
		,fact."Sale by ID"
		,fact."Service ID"
		,serv."Service Length"
		,fact."Product ID"
		,fact."Membership Version ID"
		,fact."Package Version ID"
		,fact."Gift Card ID"
        ,CASE
			WHEN serv."Service Name" IS NOT NULL
				THEN serv."Service Name"
            WHEN prod."Product Name" IS NOT NULL
				THEN prod."Product Name"
            WHEN mem."Membership Name" IS NOT NULL
				THEN mem."Membership Name"
            WHEN pack."Package Name" IS NOT NULL
				THEN pack."Package Name"
            
            /* HUNTER'S COMMENT: What to do with this???
            WHEN gc."Gift Card ID" <> 49321
				THEN CONCAT('$', ROUND(gc."Gift Card Purchase Price", 0), ' Card')
            */

			ELSE NULL
		END AS "Line Item Name"
		,fact."Item ID"
        ,item."Item Name"
		--,fact.ITEMTYPEWID as "Item Type WID"
		,itemtype."Item Type Code"
        ,fact."Item Type ID"
		,CASE
			WHEN itemtype."Item Type Code" IN ('Service','Service Refund')
				THEN 'Service'
			WHEN itemtype."Item Type Code" IN ('Product','Product Refund')
				THEN 'Product'
			WHEN itemtype."Item Type Code" IN ('Membership','Membership Refund')
				THEN 'Membership'
			WHEN itemtype."Item Type Code" IN ('Prepaid/ Gift Card','Prepaid/ Gift Card Refund')
				THEN 'Prepaid/Gift Card'
			WHEN itemtype."Item Type Code" IN ('Package','Package Refund')
				THEN 'Package'
			ELSE itemtype."Item Type Code"
		END AS "Item Type Category"
		,CASE
			WHEN fact."Final Sale Price" < 0
			THEN fact."Quantity" * -1
			ELSE fact."Quantity"
		END AS "Inventory Quantity"
		,CASE
			WHEN fact."Final Sale Price" < 0 AND fact."Item Type Value" IN (0,-90)
				THEN -1
			WHEN fact."Final Sale Price" >= 0 AND fact."Item Type Value" IN (0,-90)
				THEN 1
			WHEN fact."Final Sale Price" < 0
				THEN -1
			ELSE fact."Quantity"
		END AS "Sale Quantity"
		--,fact.INVOICESOURCE as "Invoice Source"
		,fact."Final Sale Price"
		,fact."Sale Price"
		,fact."Discount"
		,fact."Taxes"
		,CASE
			WHEN fact."Usage Type" = 'PackageUsage'
			THEN 1
			ELSE 0
		END AS "Is Package Redemption"
		--,fact.LPREDEMPTION as "Loyalty Point Redemption"
		--,fact.MEMBERSHIPREDEMPTION as "Membership Redemption"
		--,fact.GCREDEMPTION as "Giftcard Redemption"
		--,fact.CASHBACKREDEMPTION as "Cashback Redemption"
		--,fact.PRODUCTSOLDCOUNT as "Product Sold - Count"
		,fact."Campaign ID"
		,fact."Discount ID"
		,disc."Discount Name"
		,fact."Custom Discount ID"
		,fact."Custom Discount Type"
		,fact."Custom Discount"
		,fact."Closed By ID"
		--,fact.CREATEDBYWID
		--,fact.MODIFIEDBYWID
		--,fact.PODID
		--,fact.ETLCREATEDBY
		--,fact.ETLCREATEDDATE as "ETL Created Date"
		,fact."Invoice Date Time"
		,fact."Invoice Date"
		,fact."Sale Date Time"
		,fact."Sale Date"
		--,fact.APPLIEDBYWID
		--,fact.CONSIDERFORFINANCIALZERO_DISCOUNT
		--,fact.GROUPINVOICEID
		--,fact.GROUPINVOICEORDER
		--,fact.ISRECURRINGINVOICEWID
		,fact."Membership Sold"
		,fact."Membership Guest Status ID"
		,fact."First Guest Status"
		,fact."Cancel Or No-Show Status"
		,fact."Appointment PK"
		,fact."Invoice Status"
		--,fact.ISMEMBERSHIPDISCOUNTEDTWID as "Is Membership Discounted WID"
		--,fact.ISUPGRADEMEMBERSHIPWID as "Is Upgraded Membership WID"
		--,fact.ISDOWNGRADEMEMBERSHIPWID as "Is Downgraded Memberhsip WID"
		,fact."Membership User ID"
		,fact."Items Bought Previously"
		,fact."Created Date"
		--,fact.CREATEDATETIMEINCENTER as "Created Date/Time"
		,fact."Campaign Usage Date Time"
		,fact."Campaign Usage Date"
		--,fact.CLOSEDDATETIMEINCENTER as "Closed Date/Time"
		,fact."Closed Date"
		--,fact.LASTUPDATEDDATETIMEINCENTER as "Last Updated Date/Time"
		,fact."Last Updated Date"
		,fact."Is Payment Received ID"
		,fact."Gift Card Prepaid Card Sold"
		--,fact.CASH as "Cash Payment"
		--,fact.CUSTOM as "Custom Payment"
		--,fact.CHEQUE as "Check Payment"
		--,fact.CARD as "Card Payment"
		--,fact.GCPAYMENT as "Giftcard Payment"
		--,fact.LPPAYMENT as "Loyalty Points Payment"
		--,fact.MEMBERSHIPPAYMENT as "Membership Payment"
		--,fact.PREPAIDCARDPAYMENT as "Prepaid Card Payment"
		--,fact.MEMBERSHIPREVENUE as "Membership Revenue"
		--,fact.MEMBERSHIPREDEMPTIONREVENUE as "Membership Redemption Revenue"
		--,fact.MEMBERSHIPBENEFITREDEMPTIONREVENUE as "Membership Benefit Redemption Revenue"
		--,fact.GCREVENUE as "Giftcard Revenue"
		--,fact.GCREDEMPTIONREVENUE as "Giftcard Redemption Revenue"
		--,fact.PREPAIDCARDREVENUE as "Prepaid Card Revenue"
		--,fact.PACKAGEREDEMPTIONREVENUE as "Package Redemption Revenue"
		--,fact.CUSTOMPAYMENTNAME as "Custom Payment Name"
		--,fact.PAIDBYCARDSNAME
		--,fact.MEMBERSHIPIRR
		--,fact.PACKAGEIRR
		--,fact.SWITCHFROMUSERMEMBERSHIPID
		--,fact.ISREFUNDEDWID as "Is Refunded WID"
		--,fact.REFUNDDATEINCENTER as "Refund Date"
		--,fact.REFUNDDATETIMEINCENTER as "Refund Date/Time"
		,fact."Items Bought Together"
		,fact."Is Rebooked"
		,fact."Void"
		--,fact.SOLDBYS_CSV
		--,fact.RESOURCEWID
		--,fact.EQUIPMENTWID
		,fact."Therapist ID"
		,fact."Therapist Request Type Status ID"
		,fact."Previous Sale Date"
		,fact."Next Sale Date"
		--,fact.LOYALTYTIERWID as "Loyalty Tier WID"
		,fact."Appointment Status ID"
		,fact."Is Invalid Invoice"
		,fact."Comments"
		--,fact.MULTIPLESOLDBY as "Multiple Sold by"
		,fact."Is Appointment Rescheduled"
		,fact."Actual Appointment Time"
		,fact."Action Performed Date Time"
		,fact."Rebooked Appointment Count"
		--,fact.ISREDO as "Is Redo"
		--,fact.ISREDONE as "Is Redone"
		--,fact.REDOTHERAPISTWID as "Redo Therapist WID"
		--,fact.USAGETYPE as "Usage Type"
		--,fact.REFUNDSOURCEINVOICEITEMID
		--,fact.REFUNDAMOUNT as "Refund Amount"
		--,fact.REFUNDQUANTITY as "Refund Quantity"
		--,fact.ISPRICEADJUSTED
		--,fact.ORIGINALSALEPRICE as "Original Sale Price"
		,fact."Next Service Date"
		,fact."Last Service Date"
		,fact."Followup"
		,fact."Is Upsell"
		--,fact.SALETAX as "Sale Tax"
		--,fact.DISCOUNTWITHTAX as "Discount with Tax"
		--,fact.DRR as "DRR"
		--,fact.ISTAXEXEMPTED as "Is Tax Exempted"
		--,fact.DRRWITHDISCOUNTORORDERSETTING
		--,fact.REFUNDTAX as "Refund Tax"
		--,fact.ROUNDINGADJUSTMENT
		--,fact.RESTOCKQUANTITY as "Restock Quantity"
		,fact."Addon Guest Membership Status"

		,(SELECT
			ROUND(SUM(coll."Adjusted Amount"), 2)
		FROM {{ref('fct_collections')}} coll
        LEFT JOIN {{ref('dim_organization_payment_option')}} orgpay ON orgpay."Organization Payment Option ID" = coll."Organization Payment Option ID"
        WHERE 
            coll."Invoice Item ID" = fact."Invoice Item ID" AND
            coll."Amount Type" IN ('PaymentWithoutTax','RedemtionWithoutTax','MembershipUsage','PackageUsage') AND
            orgpay."Payment Type Display Name" IN ('Credit Card','Check','Cash','Custom') AND
            coll."Invoice Status" = 4
		) AS "Total Sales (Pre-Tax)"
		,(SELECT
			ROUND(SUM(coll."Adjusted Amount"), 2)
		FROM {{ref('fct_collections')}} coll
        LEFT JOIN {{ref('dim_organization_payment_option')}} orgpay ON orgpay."Organization Payment Option ID" = coll."Organization Payment Option ID"
		WHERE 
            coll."Invoice Item ID" = fact."Invoice Item ID" AND
			coll."Amount Type" IN ('PaymentWithoutTax','RedemtionWithoutTax','MembershipUsage','PackageUsage') AND
			coll."Item Type Value" IN (0,2,-90,-92) AND
			coll."Invoice Status" = 4 AND
			coll."Void" = 0
		) AS "Total Revenue"
		,(SELECT
			ROUND(SUM(coll."Adjusted Amount"), 2)
		FROM {{ref('fct_collections')}} coll
        LEFT JOIN {{ref('dim_organization_payment_option')}} orgpay ON orgpay."Organization Payment Option ID" = coll."Organization Payment Option ID"
		WHERE 
            coll."Invoice Item ID" = fact."Invoice Item ID" AND
			coll."Amount Type" IN ('PaymentWithoutTax','RedemtionWithoutTax','MembershipUsage','PackageUsage') AND
			orgpay."Payment Type Display Name" IN ('Gift Card','Membership Redemption') AND
			coll."Invoice Status" = 4
		) AS "Total Gift Card Payments"
        ,collected."User ID" AS "Collections User ID" ---column added to get the numbers of total customers in revenue/units report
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

		--,(SELECT
			--ROUND(SUM(coll."ADJUSTEDAMOUNT"), 2)
		--FROM "SKS_DB"."SKS_RAW"."BI_FACTCOLLECTIONS" coll 
			--WHERE coll.INVOICEITEMID = fact.INVOICEITEMID AND
			--coll."AMOUNTTYPE" IN (82,97,99,100) AND
			--coll.ORGPAYMENTOPTIONWID IN (41) AND
			--coll."INVOICESTATUS" = 4
		--) as "Total Package Redemption"
		--,(SELECT
			--ROUND(SUM(coll."ADJUSTEDAMOUNT"), 2)
		--FROM "SKS_DB"."SKS_RAW"."BI_FACTCOLLECTIONS" coll 
			--WHERE coll.INVOICEITEMID = fact.INVOICEITEMID AND
			--coll."AMOUNTTYPE" IN (82,97,99,100) AND
			--coll.ORGPAYMENTOPTIONWID IN (7,37,39) AND
			--coll."INVOICESTATUS" = 4
		--) as "Total Membership Payments"
		,CASE
			WHEN fact."Previous Sale Date" IS NOT NULL
			THEN DATEDIFF(Day, fact."Previous Sale Date", fact."Sale Date")
			ELSE NULL
		END AS "Days Since Last Visit"
		,CASE
			WHEN fact."Previous Sale Date" IS NULL
			THEN TRUE
			ELSE FALSE
		END AS "New Client"
		,serv."Parent Category Name" AS "Service Category"

	FROM {{ref('fct_invoice_item')}} fact
    LEFT JOIN collected AS collected ON collected."Invoice Item ID" = fact."Invoice Item ID"
    LEFT JOIN {{ref('dim_discount')}} disc ON disc."Discount ID" = fact."Discount ID"
    LEFT JOIN {{ref('dim_item_type')}} itemtype ON itemtype."Item Type ID" = fact."Item Type ID"
    LEFT JOIN {{ref('dim_service')}} serv ON serv."Service ID" = fact."Service ID"
    LEFT JOIN {{ref('dim_product')}} prod ON prod."Product ID" = fact."Product ID"
    LEFT JOIN {{ref('dim_package')}} pack ON pack."Package Version ID" = fact."Package Version ID"
    LEFT JOIN {{ref('dim_membership')}} mem ON mem."Membership Version ID" = fact."Membership Version ID"
    LEFT JOIN {{ref('dim_giftcards')}} gc ON gc."Gift Card ID" = fact."Gift Card ID"
    LEFT JOIN {{ref('dim_items')}} item ON item."Item ID" = fact."Item ID"
    WHERE fact."Is Invalid Invoice" = 0 AND fact."Void" = 0
)

,first_services AS (
	SELECT 
        *
	    ,CASE 
			WHEN "Item Type Category" = 'Service'
			THEN RANK() 
				OVER(
					PARTITION BY "User ID", "Service Category" 
					ORDER BY "Sale Date" ASC
				) 
			ELSE NULL
		END as "Service Category Visit Order"
	FROM invoices
)

SELECT * FROM first_services
ORDER BY "Invoice ID", "Invoice Item ID"