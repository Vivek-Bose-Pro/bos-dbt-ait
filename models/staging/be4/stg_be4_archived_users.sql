{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ARCHIVED_AT_ARCHIVED_USERS" AS "Archived At"
        ,"ARCHIVED_USERS_PRECOG_KEY" AS "Archived Users Precog Key"
        ,"CURRENT_RISK_SCORE_ARCHIVED_USERS" AS "Current Risk Score"
        ,"DEPARTMENT_ARCHIVED_USERS" AS "Department"
        ,"EMAIL_ARCHIVED_USERS" AS "Email"
        ,"EMPLOYEE_NUMBER_ARCHIVED_USERS" AS "Employee Number"
        ,"FIRST_NAME_ARCHIVED_USERS" AS "First Name"
        ,"ID_ARCHIVED_USERS" AS "ID"
        ,"JOB_TITLE_ARCHIVED_USERS" AS "Job Title"
        ,"JOINED_ON_ARCHIVED_USERS" AS "Joined On"
        ,"LAST_NAME_ARCHIVED_USERS" AS "Last Name"
        ,"LAST_SIGN_IN_ARCHIVED_USERS" AS "Last Sign In"
        ,"MANAGER_EMAIL_ARCHIVED_USERS" AS "Manager Email"
        ,"MANAGER_NAME_ARCHIVED_USERS" AS "Manager Name"
        ,"PHISH_PRONE_PERCENTAGE_ARCHIVED_USERS" AS "Phish Prone Percentage"
        ,"PRECOG_DELTA_KEY_ARCHIVED_USERS" AS "Precog Delta Key"
        ,"PROVISIONING_GUID_ARCHIVED_USERS" AS "Provisioning GUID"
        ,"PROVISIONING_MANAGED_ARCHIVED_USERS" AS "Provisioning Managed"
        ,"STATUS_ARCHIVED_USERS" AS "Status"
        ,"PRECOG_DELTA_VERSION_ARCHIVED_USERS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.ARCHIVED_USERS
)

SELECT *
FROM source