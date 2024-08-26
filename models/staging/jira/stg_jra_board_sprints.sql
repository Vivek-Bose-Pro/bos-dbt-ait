{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"BoardId" AS "Board ID"
        ,"Name" AS "Name"
        ,"State" AS "State"
        ,"Goal" AS "Goal"
        ,"OriginBoardId" AS "Origin Board ID"
        ,"StartDate" AS "Start Date"
        ,"EndDate" AS "End Date"
        ,"CompleteDate" AS "Complete Date"
    FROM BOS_DB.RAW."jira_BoardSprints"
)

SELECT *
FROM source