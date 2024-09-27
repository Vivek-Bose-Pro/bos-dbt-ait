{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT 
       Relationships.CUSTOMER_UNIQUE_ID AS "Id",
       Relationships.PARENT_UNIQUE_ID AS "Parent Id",
       Customers.CUSTOMER_ID AS "Customer Id",
       Customers.CUSTOMER_NAME AS "Customer Name",
       Customers.CATEGORY_ID AS "Category Id",
       Customers.CATEGORY AS "Category",
       Customers.STREET AS "Street Address",
       Customers.POSTAL_CODE AS "Postal Code",
       Customers.CITY AS "City",
       Customers.STATE_OR_PROVINCE AS "State or Province",
       Customers.COUNTRY AS "Country",
       Customers.ERP_DATE_CREATED AS "Date Created in ERP",
       Customers.ERP_CURRENCY AS "ERP Currency",
       Customers.PLANNING_REGION_ID AS "Planning Region Id",
       Customers.PLANNING_REGION AS "Planning Region",
       Relationships.JOIN_MSD AS "Join MSD"
  FROM BOS_DB.RAW.SAP_CUSTOMERS AS Customers
       INNER JOIN BOS_DB.RAW.SAP_RELATIONSHIPS_CUSTOMERS_TRANSACTIONS AS Relationships
          ON Relationships.CUSTOMER_ID = Customers.CUSTOMER_ID
 WHERE Relationships."CREATE_CUSTOMER" = true

UNION ALL

    SELECT
       Relationships.PARENT_UNIQUE_ID AS "Id",
       NULL AS "Parent Id",
       Customers.CUSTOMER_ID AS "Customer Id",
       Customers.CUSTOMER_NAME AS "Customer Name",
       Customers.CATEGORY_ID AS "Category Id",
       Customers.CATEGORY AS "Category",
       Customers.STREET AS "Street Address",
       Customers.POSTAL_CODE AS "Postal Code",
       Customers.CITY AS "City",
       Customers.STATE_OR_PROVINCE AS "State or Province",
       Customers.COUNTRY AS "Country",
       Customers.ERP_DATE_CREATED AS "Date Created in ERP",
       Customers.ERP_CURRENCY AS "ERP Currency",
       Customers.PLANNING_REGION_ID AS "Planning Region Id",
       Customers.PLANNING_REGION AS "Planning Region",
       false AS "Join MSD"
  FROM {{ ref('stg_sap_customers') }} AS Customers
       INNER JOIN {{ ref('stg_sap_relationships_customers_transactions') }} AS Relationships
          ON Relationships.PARENT_CUSTOMER_ID = Customers.CUSTOMER_ID
 WHERE Relationships."CREATE_CUSTOMER" = true
)

SELECT 
	"Id",
	"Parent Id",
	"Customer Id",
	"Customer Name",
	"Category Id",
	"Category",
	"Street Address",
	"Postal Code",
	"City",
	"State or Province",
	"Country",
	"Date Created in ERP",
	"ERP Currency",
	"Planning Region Id",
	"Planning Region",
	"Join MSD"
FROM source
