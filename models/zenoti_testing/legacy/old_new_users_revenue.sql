{{ config ( 
    enabled=false
) }}

WITH temp1 AS (

    SELECT
        users."User ID",
        app."Invoice Number",
        MIN(app."Start Date") AS "First Date"
    FROM {{ref('dim_user')}} AS users
    JOIN {{ref('fct_appointment')}} app ON users."User ID" = app."User ID"
    JOIN {{ref('rpt_invoice_item')}} inv ON app."Invoice ID" = inv."Invoice ID"
    WHERE    
        app."Appointment Status Value" = 1 --CLOSE
        AND inv."Item Type ID" = 1 --SERVICE
        AND inv."Invoice Status" = 4 --CLOSED
        AND inv."Is Invalid Invoice" = 'False'
    GROUP BY users."User ID", app."Invoice Number"
    ORDER BY users."User ID"
),

temp2 AS (
    SELECT 
        *,
        RANK() OVER(PARTITION BY "User ID" ORDER BY "First Date") AS "Date Rank"
    FROM temp1
),

temp3 AS (
    SELECT 
        *
    FROM temp2 
    WHERE "Date Rank" = 1 
    ORDER BY "User ID"
),

temp4 AS (
    SELECT
        "Closed Date",
        "Center Name",
        SUM("Final Sale Price") - SUM("Taxes") AS "New Client Revenue"
    FROM temp3
    JOIN {{ ref('rpt_invoice_item')}} inv_items ON temp3."Invoice Number" = inv_items."Invoice Number"
    LEFT JOIN {{ ref('dim_center')}} center on inv_items."Center ID" = center."Center ID"
    GROUP BY 
        "Closed Date",
        "Center Name"
    ORDER BY 
        "Closed Date" ASC,
        "Center Name"
)

SELECT * FROM temp4