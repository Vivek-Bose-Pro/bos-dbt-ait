{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		USERID as "User ID"
		,FIRSTNAME as "First Name"
		,LASTNAME as "Last Name"
		,MIDDLENAME as "Middle Name"
		,ADDRESS1 as "Address Line 1"
		,ADDRESS2 as "Address Line 2"
		,CITY as "City"
		,STATEOTHER as "State Other"
		,ZIPCODE as "ZIP Code"
		,USERTYPEID as "User Type ID"
		,USERTYPENAME as "User Type Name"
		,CREATIONDT as "Date Created"
		,CENTERID as "Center ID"
		,EMAIL as "Email"
		,HOMEPHONE as "Home Phone"
		,MOBILEPHONE as "Mobile Phone"
		,WORKPHONE as "Work Phone"
		,USERNAME as "Username"
		,USERCODE as "User Code"
		,LASTLOGIN as "Last Login"
		,GENDER as "Gender"
		,DOB as "Date Of Birth"
		,PREFERREDTHERAPIST as "Preferred Therapist"
		,PREFERREDROOM as "Preferred Room"
		,OTHERPREFERENCES as "Other Preferrences"
		,REFERRALSOURCEID as "Referral Source ID"
		,ROOMNO as "Room Number"
		,REFERREDBY as "Referred By"
		,ANNIVERSARYDATE as "Anniversary Date"
		,PREFEREDCENERID as "Preferred Center ID"
		,REGISTRATIONSOURCE as "Registration Source"
		,CUSTOMERAPPLOGIN as "Customer App Login"
		,MOBILECOUNTRYDNAME as "Mobile Country Display Name"
		,MOBILECOUNTRYSNAME as "Mobile Country Short Name"
		,STATEDISPNAME as "State Display Name"
		,STATESHORTNAME as "State Short Name"
		,STATECODE as "State Code"
		,COUNTRYDNAME as "Country Display Name"
		,COUNTRYSNAME as "Country Short Name"
		,RECEIVETRANSACTIONALSMS as "Receive Transactional SMS"
		,RECEIVEMARKETINGSMS as "Receive Marketing SMS"
		,USERPK as "User PK"
		,UNSUBSCRIBETOTRANSACTIONALEMAIL as "Unsubscribe From Transactional Email"
		,UNSUBSCRIBETOMARKETINGEMAIL as "Unsubscribe From Marketing Emails"
		,PASSWORDUPDATEDON as "Password Updated On"
		,RECEIVETRANSACTIONALEMAIL as "Receive Transactional Email"
		,RECEIVEMARKETINGEMAIL as "Receive Marketing Email"
		,ACCEPTEDTANDC as "Accepted Terms And Conditions"
		,NATIONALITYFK as "Nationality FK"
		,DOB_INCOMPLETEYEAR as "Date Of Birth Incomplete Year"
		,ORGANIZATIONID as "Organization ID"
		,VOID as "Void"
		,EMPLOYEETAGS as "Employee Tags"
		,USERTAGS as "User Tag"
		,JOBNAME as "Job Name"
		,JOBCODE as "Job Code"
		,GUESTREFERRALSOURCE as "Guest Referral Source"
		,EMAILSTATE as "Email State"
		,MANDATORYBREAKTIMEPERDAY as "Mandatory Break Time Per Day"
		,PHONECODE as "Phone Code"
		,STARTDATE as "Start Date"
		,LASTDATE as "Last Date"
		,NOSALECOMMENTS as "No Sale Comments"
		,ADDITIONALFIELD1 as "Additional Field 1"
		,ADDITIONALFIELD2 as "Additional Field 2"
		,EMPLOYEECODE as "Employee Code"
		,RELATIONSHIPMANAGER as "Relationship Manager"
		,ETLLASTUPDATEDON as "ETL Last Updated On"
		,ETLLASTUPDATEDBY as "ETL Last Updated By"
		,DATE1 as "Date 1"
		,DATE2 as "Date 2"
		,PODNAME as "Pod Name"
		,CTETLLASTUPDATEDON as "CT ETL Last Updated Date"
        ,_SDC_FILE_NAME as "SDC File Name"
        ,_SDC_LINE_NUMBER as "SDC Line Number"
        ,_SDC_LAST_MODIFIED as "SDC Last Modified"
        ,_SDC_EXTRACTED_AT as "SDC Extracted At"
        ,_SDC_RECEIVED_AT as "SDC Received At"
        ,_SDC_BATCHED_AT as "SDC Batched At"
        ,_SDC_DELETED_AT as "SDC Deleted At"
        ,_SDC_SEQUENCE as "SDC Sequence"
        ,_SDC_TABLE_VERSION as "SDC Table Version"
        ,ROW_NUMBER() OVER (PARTITION BY "User ID" ORDER BY "User ID", "ETL Last Updated On" DESC) AS "User ID Count" 
    FROM RAW.BI_DIMUSER
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "User ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE