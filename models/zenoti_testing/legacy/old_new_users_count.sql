{{ config ( 
    enabled=false
) }}

WITH temp1 AS (

    SELECT
        users."User ID",
        app."Invoice Number",
        center."Center Name",
        MIN(app."Start Date") AS "First Date"
    FROM {{ref('dim_user')}} AS users
    JOIN {{ref('fct_appointment')}} app ON users."User ID" = app."User ID"
    JOIN {{ref('rpt_invoice_item')}} inv ON app."Invoice ID" = inv."Invoice ID"
    LEFT JOIN {{ref('dim_center')}} center on inv."Center ID" = center."Center ID"
    WHERE    
        app."Appointment Status Value" = 1 --CLOSE
        AND inv."Item Type ID" = 1 --SERVICE
        AND inv."Invoice Status" = 4 --CLOSED
        AND inv."Is Invalid Invoice" = 'False'
    GROUP BY users."User ID", app."Invoice Number", center."Center Name"
    ORDER BY users."User ID"
),

temp2 AS (
    SELECT 
        *,
        RANK() OVER(PARTITION BY "User ID" ORDER BY "First Date") AS "Date Rank",
        RANK() OVER(PARTITION BY "User ID" ORDER BY "First Date") AS "New User Count"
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
        "First Date",
        "Center Name",
        COUNT(*) AS "New Client Count"
    FROM temp3
    GROUP BY 
        "Center Name",
        "First Date"
    ORDER BY 
        "First Date",
        "Center Name"
)

SELECT * FROM temp4