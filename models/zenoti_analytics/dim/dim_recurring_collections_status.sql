SELECT *
FROM {{ ref('dim_status') }} AS dimstatus
WHERE dimstatus."Status Type Code" = 'RecurringCollectionsStatus'