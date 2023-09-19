WITH "Appointment" AS (
    SELECT *
    FROM {{ref('stg_fact_appointment')}}
)

SELECT *
FROM "Appointment"
ORDER BY "Fact Appointment ID"