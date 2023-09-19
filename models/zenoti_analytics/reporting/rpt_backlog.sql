{{ config(
  enabled=true
) }}

SELECT *
FROM {{ref('rpt_invoice_item')}}
WHERE "Invoice Date Time" >= CURRENT_TIMESTAMP