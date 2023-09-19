{{ config(
  enabled=true
) }}

SELECT *
FROM {{ref('rpt_invoice_item')}}
--For testing against production db
--FROM "SKS_DB"."SKS_ANALYTICS"."FACT_INVOICEITEM"
WHERE 
    "Closed Date" <= CURRENT_DATE
    AND "Closed Date" IS NOT NULL
    AND "Invoice Status" = 4
    AND "Closed Date" >= DATEADD(year,-3,CURRENT_DATE)