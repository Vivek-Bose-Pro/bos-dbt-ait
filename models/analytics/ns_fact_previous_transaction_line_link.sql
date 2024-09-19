{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_previous_transaction_line_link') }}
),

group_by AS (
    SELECT 
    SUM("Foreign Amount") AS "Foreign Amount"
    ,"Link Type"
    ,"Next Document"
    ,MAX("Next Line") as "Next Line"
    ,"Next Type"
    ,"Previous Document"
    ,"Previous Line"
    ,"Previous Type"
    ,"Last Modified Date"
    FROM source
    WHERE "Next Type" = 'CustPymt'
    --AND "Next Document" = '644936'
    GROUP BY 
    "Link Type"
    ,"Next Document"
    ,"Next Type"
    ,"Previous Document"
    ,"Previous Line"
    ,"Previous Type"
    ,"Last Modified Date"
)

/*dupe_filter AS (
    SELECT *
    FROM (
        SELECT
            *
            ,ROW_NUMBER() OVER (PARTITION BY "Next Document", "Next Line", "Previous Document", "Previous Line" ORDER BY "Last Modified Date" DESC) AS "Sort Order"
        FROM group_by
    ) AS tbl
    WHERE "Sort Order" = 1
)*/

SELECT *
FROM group_by
ORDER BY  "Previous Document" asc
