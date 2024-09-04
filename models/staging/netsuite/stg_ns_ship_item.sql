{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACCOUNT_SHIPITEM" AS "Account"
        ,"COSTBASIS_SHIPITEM" AS "Cost Basis"
        ,"COUNTRIES_SHIPITEM" AS "Countries"
        ,"DESCRIPTION_SHIPITEM" AS "Description"
        ,"DISCOUNTRATE_SHIPITEM" AS "Discount Rate"
        ,"DISPLAYNAME_SHIPITEM" AS "Display Name"
        ,"DOIFTOTAL_SHIPITEM" AS "Do If Total"
        ,"DOIFTOTALOPERATOR_SHIPITEM" AS "Do If Total Operator"
        ,"DOIFWEIGHT_SHIPITEM" AS "Do If Weight"
        ,"DOIFWEIGHTAMT_SHIPITEM" AS "Do If Weight Amount"
        ,"DOIFWEIGHTOPERATOR_SHIPITEM" AS "Do If Weight Operator"
        ,"DOIFWEIGHTUNIT_SHIPITEM" AS "Do If Weight Unit"
        ,"EXCLUDECOUNTRIES_SHIPITEM" AS "Exclude Countries"
        ,"EXCLUDESITES_SHIPITEM" AS "Exclude Sites"
        ,"FEDEXONERATE_SHIPITEM" AS "FedEx One Rate"
        ,"FREEIFORDERTOTALISOVERAMOUNT_SHIPITEM" AS "Free If Order Total Is Over Amount"
        ,"HASMAXIMUMSHIPPINGCOST_SHIPITEM" AS "Has Maximum Shipping Cost"
        ,"HASMINIMUMSHIPPINGCOST_SHIPITEM" AS "Has Minimum Shipping Cost"
        ,"ID_SHIPITEM" AS "ID"
        ,"INVT_DISPNAME_SHIPITEM" AS "Inventory Display Name"
        ,"ISFREEIFORDERTOTALISOVER_SHIPITEM" AS "Is Free If Order Total Is Over"
        ,"ISINACTIVE_SHIPITEM" AS "Is Inactive"
        ,"ISONLINE_SHIPITEM" AS "Is Online"
        ,"ISSHIPPINGBYWEIGHTBRACKETED_SHIPITEM" AS "Is Shipping By Weight Bracketed"
        ,"ITEMID_SHIPITEM" AS "Item ID"
        ,"NEEDSALLFREESHIPPINGITEMS_SHIPITEM" AS "Needs All Free Shipping Items"
        ,"OMITPACKAGING_SHIPITEM" AS "Omit Packaging"
        ,"PRECOG_DELTA_KEY_SHIPITEM" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_SHIPITEM" AS "Precog Delta Version"
        ,"SHIPITEM_PRECOG_KEY" AS "Ship Item Precog Key"
        ,"SHIPPINGASPERCENTAGEOFTOTAL_SHIPITEM" AS "Shipping As Percentage Of Total"
        ,"SHIPPINGBYWEIGHTPERUNIT_SHIPITEM" AS "Shipping By Weight Per Unit"
        ,"SHIPPINGFLATRATEAMOUNT_SHIPITEM" AS "Shipping Flat Rate Amount"
        ,"SHIPPINGPERITEMAMOUNT_SHIPITEM" AS "Shipping Per Item Amount"
        ,"SUBSIDIARY_SHIPITEM" AS "Subsidiary"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.SHIPITEM
)

SELECT *
FROM source