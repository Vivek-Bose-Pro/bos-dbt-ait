{{ config(
  enabled=true
) }}

WITH guests as (
	SELECT
        u."User ID"
        ,u."Full Name"
        ,u."Email"
        ,(SELECT
            MIN(invoice."Created Date")
            --FROM "SKS_DB"."SKS_RAW"."BI_FACTINVOICEITEM" invoice
            FROM {{ref('rpt_invoice_item')}} invoice
                WHERE invoice."User ID" = u."User ID" 
                AND "Created Date" <= CURRENT_DATE
                AND "Invoice Status" = 4
        ) as "Created Date"
        ,(SELECT
            MIN(invoice."Sale Date")
            --FROM "SKS_DB"."SKS_RAW"."BI_FACTINVOICEITEM" invoice
            FROM {{ref('rpt_invoice_item')}} invoice
                WHERE invoice."User ID" = u."User ID" 
                AND "Sale Date" <= CURRENT_DATE
                AND "Invoice Status" = 4
        ) as "First Visit Date"
        ,(SELECT
            MAX(invoice."Sale Date")
            --FROM "SKS_DB"."SKS_RAW"."BI_FACTINVOICEITEM" invoice
            FROM {{ref('rpt_invoice_item')}} invoice
                WHERE invoice."User ID" = u."User ID" 
                AND "Sale Date Time" <= CURRENT_TIMESTAMP
                AND "Invoice Status" = 4
        ) as "Last Purchase Date"
        ,(SELECT
            MIN(invoice."Sale Date Time")
            --FROM "SKS_DB"."SKS_RAW"."BI_FACTINVOICEITEM" invoice
            FROM {{ref('rpt_invoice_item')}} invoice
                WHERE invoice."User ID" = u."User ID"
                AND "Sale Date Time" >= CURRENT_TIMESTAMP
        ) as "Next Appointment Date"
        ,(SELECT
            ROUND(SUM(invoices."Total Revenue"), 2)
            --FROM "SKS_DB"."SKS_ANALYTICS"."FACT_INVOICEITEM" invoices
            FROM {{ref('rpt_invoice_item')}} invoices
                WHERE invoices."User ID" = u."User ID"
                AND "Closed Date" IS NOT NULL
                AND "Invoice Status" = 4
                AND "Sale Date Time" <= CURRENT_TIMESTAMP
        ) as "Lifetime Revenue"
        ,(SELECT
            ROUND(SUM(invoices."Total Revenue"),2)
            --FROM "SKS_DB"."SKS_ANALYTICS"."FACT_INVOICEITEM" invoices
            FROM {{ref('rpt_invoice_item')}} invoices
                WHERE invoices."User ID" = u."User ID"
                AND "Closed Date" IS NOT NULL
                AND "Invoice Status" = 4
                AND "Sale Date Time" <= CURRENT_TIMESTAMP
                AND DATEDIFF(Day, "Sale Date", CURRENT_DATE) <= 730
                AND DATEDIFF(Day, "Sale Date", CURRENT_DATE) >= 0
        ) as "2-Year Revenue"
        --,u.CENTERID
        --,u.LASTLOGIN
        ,CASE
            WHEN u."Gender" = 0 THEN 'Female'
            WHEN u."Gender" = 1 THEN 'Male'
            ELSE 'Not Provided'
        END as "Gender"
        ,CAST(u."Date Of Birth" as DATE) as "Date Of Birth"
        ,CAST(u."Anniversary Date" as DATE) as "Anniversary Date"
        ,CASE
            WHEN u."Customer App Login" = 0
                THEN 'Yes'
            ELSE 'No'
        END as "Has Used App"
        --,u.USERPK
        ,u."Void"
        ,CASE
            WHEN u."Guest Referral Source" IS NULL
                AND u."Registration Source" = 2
                THEN 'Web Registration'
            WHEN u."Guest Referral Source" IS NULL
                AND u."Registration Source" = 0
                THEN 'Blank'
            WHEN u."Guest Referral Source" IS NULL
                AND u."Registration Source" <> 0
                AND u."Registration Source" <> 2
                THEN itemsource."Source Name"
            ELSE u."Guest Referral Source"
        END as "Guest Referral Source"
        --,u.CULTUREDISPNAME
        --,u.LANGDISPNAME
        --,u.REGISTRATIONSOURCE as "Registration Source"
        ,itemsource."Source Name" as "Registration Source"
        ,u."City"
        ,u."ZIP Code"
        ,u."State Short Name" as "State"
        ,u."Country Short Name" as "Country"
        ,u."User Type Name" as "User Type"
        --,u.ETLLASTUPDATEDON as "ETL Last Updated"

    FROM {{ref('dim_user')}} u
    LEFT JOIN {{ref('dim_item_source')}} itemsource ON itemsource."Source Number" = u."Registration Source"
	--WHERE u."Void" = 0
)
,guest_retention as (
	SELECT 
        *
        ,DATEDIFF(Year, "Date Of Birth", CURRENT_DATE) as "Age"
        ,DATEDIFF(Day, "First Visit Date", CURRENT_DATE) as "Days Since First Visit"
        ,DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) as "Days Since Last Visit"
        ,CASE 
            WHEN "User Type" = 'Employee'
                THEN 'Employee'
            WHEN DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) <= DATEDIFF(Day, "First Visit Date", CURRENT_DATE) 
            AND DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) <= 180
                THEN 'Retained'
            WHEN DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) > 365
            AND "Next Appointment Date" IS NOT NULL
                THEN 'Lost Client - Has Appointment'
            WHEN DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) > 365
                THEN 'Lost Client'
            WHEN DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) > 180
            AND "Next Appointment Date" IS NOT NULL
                THEN 'Lapsed Client - Has Appointment'
            WHEN DATEDIFF(Day, "Last Purchase Date", CURRENT_DATE) > 180
                THEN 'Lapsed Client'
            WHEN DATEDIFF(Day, "First Visit Date", CURRENT_DATE) IS NULL
            AND "Next Appointment Date" IS NOT NULL
                THEN 'New Client - Has Appointment'
            WHEN DATEDIFF(Day, "First Visit Date", CURRENT_DATE) IS NULL
                THEN 'Lead'
            ELSE 'Unknown'
        END as "Guest Status"
        ,CASE
            WHEN "2-Year Revenue" >= 10000
                THEN 'Elite'
            WHEN "2-Year Revenue" >= 5000
                THEN 'Enthusiast'
            WHEN "2-Year Revenue" >= 2500
                THEN 'Engaged'
            WHEN "2-Year Revenue" >= 1000
                THEN 'Potential'
            WHEN "2-Year Revenue" >= 1
                THEN 'Sampling'
            ELSE 'No Spending'
        END as "Spending Group"
        ,CASE
            WHEN "Age" >= 60
                THEN '60+'
            WHEN "Age" >= 50
                THEN '50s'
            WHEN "Age" >= 40
                THEN '40s'
            WHEN "Age" >= 30
                THEN '30s'
            WHEN "Age" < 30
                THEN 'Under 30'
            ELSE 'Not Provided'
        END as "Age Group"
	FROM guests
)

SELECT * FROM guest_retention