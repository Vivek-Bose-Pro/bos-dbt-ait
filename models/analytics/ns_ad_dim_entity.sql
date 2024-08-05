{{config(enabled=true)}}

WITH source AS (
    SELECT 
    e."Alt Name"
    ,e."Comments"
    ,e."Contact"
    ,e."Customer"
    ,e."Date Created"
    ,e."Email"
    ,e."Employee"
    ,e."Entity Precog Key"
    ,e."Entity ID"
    ,e."Entity Number"
    ,e."Entity Title"
    ,e."External Id"
    ,e."First Name"
    ,e."ID Entity"
    ,e."Is Inactive"
    ,e."Is Person"
    ,e."Last Modified Date"
    ,e."Last Name"
    ,e."Middle Name"
    ,CASE 
        WHEN e."Parent" IS NULL THEN p."Precog Delta Key"
        ELSE e."Parent"
        END
        AS "Parent Entity"
    ,CASE
        WHEN e."Entity Title" IS NULL THEN  p."Entity Title"
        ELSE e."Entity Title"
        END
        AS "Parent Entity Title"
--    ,CASE 
--        WHEN p."Parent" IS NULL THEN pp."Precog Delta Key"
--        ELSE p."Parent"
--        END
--        AS "Parent Parent Entity"
--    ,CASE
--        WHEN p."Entity Title" IS NULL THEN  pp."Entity Title"
--        ELSE p."Entity Title"
--        END
--        AS "Parent Parent Entity Title"
    ,e."Phone"
    ,e."Precog Delta Key"
    ,e."Precog Delta Version"
    ,e."Salutation"
    ,e."Title"
    ,e."Top Level Parent"
    ,e."Type"
    ,e."Vendor"
    FROM {{ ref('stg_ns_ad_entity') }} e
        LEFT JOIN {{ ref('stg_ns_ad_entity') }} p
    ON e."Parent" = p."Precog Delta Key"
--            LEFT JOIN {{ ref('stg_ns_ad_entity') }} pp
--    ON p."Parent" = pp."Precog Delta Key"
)

SELECT *
FROM source