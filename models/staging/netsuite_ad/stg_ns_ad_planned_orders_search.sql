{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        GROUP_FORMULADATE AS "Group Formula Date"
        ,GROUP_ISFIRMED AS "Group Is Firmed"
        ,GROUP_ISRELEASED AS "Group Is Released"
        ,SUM_QUANTITY AS "Sum Quantity"
        ,GROUP_PLANNEDORDERSTATUS__TEXT AS "Group Planned Order Status Text"
        ,GROUP_PLANNEDORDERSTATUS AS "Group Planned Order Status"
        ,GROUP_ITEM__TEXT AS "Group Item Text"
        ,GROUP_ITEM AS "Group Item"
        ,GROUP_LOCATION__TEXT AS "Group Location Text"
        ,GROUP_LOCATION AS "Group Location"
        ,GROUP_SOURCELOCATION__TEXT AS "Group Source Location Text"
        ,GROUP_SOURCELOCATION AS "Group Source Location"
        ,GROUP_TRANTYPE__TEXT AS "Group Transaction Type Text"
        ,GROUP_TRANTYPE AS "Group Transaction Type"
    FROM BOS_DB.RAW.RIVERY_NS_PLANNED_ORDERS_SEARCH
)

SELECT *
FROM source