{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACTIVE_USERS_PRECOG_KEY" AS "Active Users Precog Key"
        ,"CURRENT_RISK_SCORE_ACTIVE_USERS" AS "Current Risk Score"
        ,"DEPARTMENT_ACTIVE_USERS" AS "Department"
        ,"EMAIL_ACTIVE_USERS" AS "Email"
        ,"EMPLOYEE_NUMBER_ACTIVE_USERS" AS "Employee Number"
        ,"FIRST_NAME_ACTIVE_USERS" AS "First Name"
        ,"ID_ACTIVE_USERS" AS "ID"
        ,"JOB_TITLE_ACTIVE_USERS" AS "Job Title"
        ,"JOINED_ON_ACTIVE_USERS" AS "Joined On"
        ,"LAST_NAME_ACTIVE_USERS" AS "Last Name"
        ,"LAST_SIGN_IN_ACTIVE_USERS" AS "Last Sign In"
        ,"MANAGER_EMAIL_ACTIVE_USERS" AS "Manager Email"
        ,"MANAGER_NAME_ACTIVE_USERS" AS "Manager Name"
        ,"PHISH_PRONE_PERCENTAGE_ACTIVE_USERS" AS "Phish Prone Percentage"
        ,"PRECOG_DELTA_KEY_ACTIVE_USERS" AS "Precog Delta Key"
        ,"PROVISIONING_GUID_ACTIVE_USERS" AS "Provisioning GUID"
        ,"PROVISIONING_MANAGED_ACTIVE_USERS" AS "Provisioning Managed"
        ,"STATUS_ACTIVE_USERS" AS "Status"
        ,"PRECOG_DELTA_VERSION_ACTIVE_USERS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.ACTIVE_USERS
)

SELECT *
FROM source