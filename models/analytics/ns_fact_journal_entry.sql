{{config(enabled=true)}}

WITH source AS (
    SELECT
        "Journal Entry Line List Internal ID"
        ,"List ID" AS "Journal Entry Line List ID"
        ,"Created Date"
        ,"Currency Internal ID"
        ,"Currency Name"
        ,"Exchange Rate"
        ,"Journal Entry Line List External ID"
        ,"Last Modified Date"
        ,"Account Internal ID"
        ,"Account Name"
        ,"Class Internal ID"
        ,"Class Name"
        ,CASE 
            WHEN "Line List Credit" IS NULL THEN ("Line List Debit" * -1)
            ELSE "Line List Credit"
            END AS "Journal Entry Amount"
        ,"Department Internal ID"
        ,"Department Name"
        ,"Line List Eliminate"
        ,"Line List Entity Internal ID"
        ,"Line List Entity Name"
        ,"Line List Line"
        ,"Location Internal ID"
        ,"Location Name"
        ,"Line List Memo"
        ,"Memo"
        ,"Posting Period Internal ID"
        ,"Posting Period Name"
        ,"Reversal Date"
        ,"Reversal Entry"
        ,"Subsidiary Internal ID"
        ,"Subsidiary Name"
        ,"Transaction Date"
        ,"Transaction ID"
    FROM {{ ref('stg_ns_journal_entry_line_list') }}
)

SELECT *
FROM source