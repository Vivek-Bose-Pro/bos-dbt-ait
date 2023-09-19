{{ config(
  enabled=true
) }}

WITH source as (

    SELECT DISTINCT
        collections."Sale Date"
        ,collections."Center ID"
        ,collections."Invoice Status"
        ,dim_status."Status Code"
        ,collections."Invoice Number"
        ,collections."Payment Type"
        ,collections."Amount By Payment"

    FROM {{ref('fct_collections')}} collections
    LEFT JOIN {{ref('dim_status')}} dim_status ON collections."Invoice Status" = dim_status."Status Value"

    WHERE dim_status."Status Code" LIKE 'Open'
        AND collections."Sale Date" BETWEEN '2017-12-27' AND CURRENT_DATE
        AND collections."Amount By Payment" <> 0
        AND "Amount Type" IN ('PaymentWithoutTax','Tips','EnvironmentalFee','TaxCollected','Membershipusage', 'PackageUsage')

    ORDER BY
    collections."Sale Date" DESC
    ,collections."Center ID"
    ,collections."Invoice Number"
)
SELECT * FROM source 