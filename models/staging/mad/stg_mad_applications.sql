{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        "APP_ID_APPLICATIONS" AS "App ID"
        ,"APPLICATION_TEMPLATE_ID_APPLICATIONS" AS "Application Template ID"
        ,"APPLICATIONS_PRECOG_KEY" AS "Applications Precog Key"
        ,"CREATED_DATE_TIME_APPLICATIONS" AS "Created Date Time"
        ,"DEFAULT_REDIRECT_URI_APPLICATIONS" AS "Default Redirect URI"
        ,"DESCRIPTION_APPLICATIONS" AS "Description"
        ,"DISPLAY_NAME_APPLICATIONS" AS "Display Name"
        ,"GROUP_MEMBERSHIP_CLAIMS_APPLICATIONS" AS "Group Membership Claims"
        ,"ID_APPLICATIONS" AS "ID"
        ,"INFO_LOGO_URL_APPLICATIONS" AS "Info Logo URL"
        ,"IS_FALLBACK_PUBLIC_CLIENT_APPLICATIONS" AS "Is Fallback Public Client"
        ,"PARENTAL_CONTROL_SETTINGS_LEGAL_AGE_GROUP_RULE_APPLICATIONS" AS "Parental Control Settings Legal Age Group Rule"
        ,"PRECOG_DELTA_KEY_APPLICATIONS" AS "Precog Delta Key"
        ,"PUBLISHER_DOMAIN_APPLICATIONS" AS "Publisher Domain"
        ,"REQUEST_SIGNATURE_VERIFICATION_IS_SIGNED_REQUEST_REQUIRED_APPLICATIONS" AS "Request Signature Verification Is Signed Request Required"
        ,"SERVICE_PRINCIPAL_LOCK_CONFIGURATION_ALL_APPLICATIONS" AS "Service Principal Lock Configuration All"
        ,"SERVICE_PRINCIPAL_LOCK_CONFIGURATION_CREDENTIALS_WITH_USAGE_SIGN_APPLICATIONS" AS "Service Principal Lock Configuration Credentials With Usage Sign"
        ,"SERVICE_PRINCIPAL_LOCK_CONFIGURATION_CREDENTIALS_WITH_USAGE_VERIFY_APPLICATIONS" AS "Service Principal Lock Configuration Credentials With Usage Verify"
        ,"SERVICE_PRINCIPAL_LOCK_CONFIGURATION_IDENTIFIER_URIS_APPLICATIONS" AS "Service Principal Lock Configuration Identifier URIs"
        ,"SERVICE_PRINCIPAL_LOCK_CONFIGURATION_IS_ENABLED_APPLICATIONS" AS "Service Principal Lock Configuration Is Enabled"
        ,"SERVICE_PRINCIPAL_LOCK_CONFIGURATION_TOKEN_ENCRYPTION_KEY_ID_APPLICATIONS" AS "Service Principal Lock Configuration Token Encryption Key ID"
        ,"SIGN_IN_AUDIENCE_APPLICATIONS" AS "Sign-In Audience"
        ,"WEB_HOME_PAGE_URL_APPLICATIONS" AS "Web Home Page URL"
        ,"WEB_IMPLICIT_GRANT_SETTINGS_ENABLE_ACCESS_TOKEN_ISSUANCE_APPLICATIONS" AS "Web Implicit Grant Settings Enable Access Token Issuance"
        ,"WEB_IMPLICIT_GRANT_SETTINGS_ENABLE_ID_TOKEN_ISSUANCE_APPLICATIONS" AS "Web Implicit Grant Settings Enable ID Token Issuance"
        ,"WEB_LOGOUT_URL_APPLICATIONS" AS "Web Logout URL"
        ,"PRECOG_DELTA_VERSION_APPLICATIONS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.APPLICATIONS
)

SELECT *
FROM source