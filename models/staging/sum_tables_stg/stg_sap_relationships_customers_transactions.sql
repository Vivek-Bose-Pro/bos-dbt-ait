{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            SOLD_TO_NUMBER,
            SHIP_TO_NUMBER,
            KEY,
            CREATE_CUSTOMER,
            CREATE_PARENT_CUSTOMER,
            CUSTOMER_ID,
            PARENT_CUSTOMER_ID,
            CUSTOMER_UNIQUE_ID,
            PARENT_UNIQUE_ID,
            JOIN_MSD,
    FROM BOS_DB.RAW.SAP_RELATIONSHIPS_CUSTOMERS_TRANSACTIONS
)

SELECT *
FROM source
