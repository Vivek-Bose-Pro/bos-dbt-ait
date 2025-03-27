{{config(enabled=true)}}

/*
 * One additional detail that would be nice would be to get the Country value from the "Main Address"
 *
 * I don't think we're bringing in all addresses. There's an entity address table in one of the staging
 * schemas, but I can't match any of the location address ids to that table.
 *
 *
 * This query should be unioned with
 * - SAP Locations
 * 
 */

WITH Location_Joins AS (
    SELECT 
        TO_CHAR(Locations."ID Location") AS "ID"
        ,Locations."Full Name" AS "Location"
        ,PreferredLocations."Full Name" AS "Planning Location"
        ,CASE 
            WHEN Locations."Full Name" LIKE '%-RMA%' OR Locations."Full Name" LIKE '%Repair%' THEN 'Repair'
            WHEN Locations."Full Name" LIKE 'DV-%' THEN 'Virtual'
            ELSE 'Physical'
        END AS "Location Type"
        ,CASE 
            WHEN Locations."Include In Supply Planning" LIKE 'T' THEN 'Yes'
            ELSE 'No'
        END AS "Include in Supply Planning"
        ,Locations."Subsidiary" AS "Subsidiary ID"
        ,Subsidiaries."Name" AS "Subsidiary"
        ,CASE 
            WHEN Locations."Is Inactive" LIKE 'T' THEN 'Inactive'
            ELSE 'Active'
        END AS "Status"
    FROM {{ref('ns_ad_dim_location')}} AS Locations
    INNER JOIN {{ref('ns_ad_dim_subsidiary')}} AS Subsidiaries ON Subsidiaries."ID Subsidiary" = Locations."Subsidiary"
    LEFT JOIN {{ref('ns_ad_dim_location')}} AS PreferredLocations ON PreferredLocations."ID Location" = Locations."Plan Prefer Locaction"
)

SELECT *
FROM Location_Joins