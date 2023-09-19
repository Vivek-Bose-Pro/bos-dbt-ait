WITH "Employee Pay" AS (
    SELECT *
    FROM {{ref('stg_fact_employee_pay')}}
)

SELECT *
FROM "Employee Pay"
ORDER BY "Fact Employee Pay ID"