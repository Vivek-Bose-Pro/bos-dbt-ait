{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "OpportunityCompetitorId" AS "Opportunity Competitor ID"
        ,"CompetitorId" AS "Competitor ID"
        ,"Import Sequence Number" AS "Import Sequence Number"
        ,"name" AS "Name"
        ,"OpportunityId" AS "Opportunity ID"
        ,"Record Created On" AS "Record Created On"
        ,"Time Zone Rule Version Number" AS "Time Zone Rule Version Number"
        ,"UTC Conversion Time Zone Code" AS "UTC Conversion Time Zone Code"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_OpportunityCompetitors"
)

SELECT *
FROM source