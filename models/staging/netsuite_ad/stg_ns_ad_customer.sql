{{ config(schema="STAGING", enabled=true) }}

with
    source as (
        select
            "ALCOHOLRECIPIENTTYPE_CUSTOMER" as "Alcohol Recipient Type",
            "ALTNAME_CUSTOMER" as "Alt Name",
            "BALANCESEARCH_CUSTOMER" as "Balance Search",
            "CATEGORY_CUSTOMER" as "Category",
            "CLICKSTREAM_CUSTOMER" as "Clickstream",
            "COMMENTS_CUSTOMER" as "Comments",
            "COMPANYNAME_CUSTOMER" as "Company Name ",
            "CONSOLBALANCESEARCH_CUSTOMER" as "Consol Balance Search ",
            "CONSOLDAYSOVERDUESEARCH_CUSTOMER" as "Consol Days Overdue Search",
            "CONSOLOVERDUEBALANCESEARCH_CUSTOMER" as "Consol Overdue Balance Search",
            "CONSOLUNBILLEDORDERSSEARCH_CUSTOMER" as "Consol Unbilled Orders Search",
            "CONTACT_CUSTOMER" as "Contact",
            "CONTACTLIST_CUSTOMER" as "Contact List",
            "CREDITHOLDOVERRIDE_CUSTOMER" as "Credit Hold Override",
            "CREDITLIMIT_CUSTOMER" as "Credit Limit",
            "CSEG_BPRO_REGION_CUSTOMER" as "Cseg Bpro Region",
            "CURRENCY_CUSTOMER" as "Currency",
            "CUSTENTITY_2663_CUSTOMER_REFUND_CUSTOMER"
            as "Cust Entity 2663 Customer Refund",
            "CUSTENTITY_2663_DIRECT_DEBIT_CUSTOMER" as "Cust Entity 2663 Direct Debit",
            "CUSTENTITY_ALF_CUST_HIDE_SERVICE_PERIODS_CUSTOMER"
            as "Cust Entity Alf Cust Hide Service Periods",
            "CUSTENTITY_ALF_CUSTOMER_HIDE_TOTAL_VAT_CUSTOMER"
            as "Cust Entity Alf Customer Hide Total Vat",
            "CUSTENTITY_ALF_CUSTOMER_STORE_PDF_CUSTOMER"
            as "Cust Entity Alf Customer Store PDF",
            "CUSTENTITY_ATLAS_CUSTOMER_PROBABILITY_CUSTOMER"
            as "Cust Entity Atlas Customer Probability",
            "CUSTENTITY_ATLAS_HIGH_IMPACT_CUSTOMER" as "Cust Entity Atlas High Impact",
            "CUSTENTITY_AVA_EXEMPTCERTNO_CUSTOMER" as "Cust Entity Ava Exempt Cert No",
            "CUSTENTITY_CUS_PREF_LOC_CUSTOMER" as "Cust Entity Cus Pref Loc",
            "CUSTENTITY_MHI_AVAIL_SHIP_METHOD_CUSTOMER"
            as "Cust Entity Mhi Avail Ship Method",
            "CUSTENTITY_MHI_BOSEPRO_CONSORTIUMS_CUSTOMER"
            as "Cust Entity Mhi Bosepro ConsortiuMs",
            "CUSTENTITY_MHI_BOSEPRO_CUSTOMER_CLASSFIC_CUSTOMER"
            as "Cust Entity Mhi Bosepro Customer Classfic",
            "CUSTENTITY_MHI_BOSEPRO_PURCHASE_MODE_CUSTOMER"
            as "Cust Entity Mhi Bosepro Purchase Mode",
            "CUSTENTITY_MHI_BP_CUSTOMER_INCOTERMS_CUSTOMER"
            as "Cust Entity Mhi Bp Customer IncoterMs",
            "CUSTENTITY_MHI_BP_CUSTOMER_NAME_3_CUSTOMER"
            as "Cust Entity Mhi Bp Customer Name 3",
            "CUSTENTITY_MHI_BP_CUSTOMER_NAME_4_CUSTOMER"
            as "Cust Entity Mhi Bp Customer Name 4",
            "CUSTENTITY_MHI_BP_ENGLISH_COMPANY_NAME_CUSTOMER"
            as "Cust Entity Mhi Bp English Company Name",
            "CUSTENTITY_MHI_BP_REPAIR_PROVIDER_CUSTOMER" as "Repair Provider",
            "CUSTENTITY_MHI_DEFAULT_BILL_ADDRESS_CUSTOMER"
            as "Cust Entity Mhi Default Bill Address",
            "CUSTENTITY_MHI_DEFAULT_SHIP_ADDRESS_CUSTOMER"
            as "Cust Entity Mhi Default Ship Address",
            "CUSTENTITY_MHI_DPS_STATUS_CUSTOMER" as "Cust Entity Mhi DPS Status",
            "CUSTENTITY_MHI_ONLINE_RETURNS_CUSTOMER" as "Cust Entity Mhi Online Returns"
            ,
            "CUSTENTITY_MHI_PARTNERPROGRAM_CUSTOMER" as "Cust Entity Mhi Partnerprogram"
            ,
            "CUSTENTITY_MHI_SHIPPING_ITEM_CUSTOMER" as "Cust Entity Mhi Shipping Item",
            "CUSTENTITY_NAW_TRANS_NEED_APPROVAL_CUSTOMER"
            as "Cust Entity Naw Trans Need Approval",
            "CUSTENTITY_SPS_ACCEPT_TP_UOM_CUSTOMER" as "Cust Entity SPS Accept TP UOM",
            "CUSTENTITY_SPS_ENABLE_IF_TO_INV_SOURCING_CUSTOMER"
            as "Cust Entity SPS Enable If To Inv Sourcing",
            "CUSTENTITY_SPS_ENABLE_INVOICE_WORKFLOW_CUSTOMER"
            as "Cust Entity SPS Enable Invoice Workflow",
            "CUSTENTITY_SPS_LOT_EXP_FLAG_CUSTOMER" as "Cust Entity SPS Lot Exp Flag",
            "CUSTENTITY_SPS_LOT_MAN_PACK_QTYS_CUSTOMER"
            as "Cust Entity SPS Lot Man Pack QTYS",
            "CUSTENTITY_SPS_TP_PRICE_ACCEPT_CUSTOMER"
            as "Cust Entity SPS TP Price Accept",
            "CUSTOMER_PRECOG_KEY" as "Customer Precog Key",
            "DATECLOSED_CUSTOMER" as "Date Closed",
            "DATECREATED_CUSTOMER" as "Date Created",
            "DEFAULTALLOCATIONSTRATEGY_CUSTOMER" as "Default Allocation Strategy",
            "DEFAULTBILLINGADDRESS_CUSTOMER" as "Default Billing Address",
            "DEFAULTSHIPPINGADDRESS_CUSTOMER" as "Default Shipping Address",
            "DUPLICATE_CUSTOMER" as "Duplicate",
            "EMAIL_CUSTOMER" as "Email",
            "EMAILPREF_CUSTOMER" as "Email Pref",
            "EMAILTRANSACTIONS_CUSTOMER" as "Email Transactions",
            "ENTITYID_CUSTOMER" as "Entity ID",
            "ENTITYNUMBER_CUSTOMER" as "Entity Number",
            "ENTITYSTATUS_CUSTOMER" as "Entity Status",
            "ENTITYTITLE_CUSTOMER" as "Entity Title",
            "EXTERNALID_CUSTOMER" as "External ID",
            "FAXTRANSACTIONS_CUSTOMER" as "Fax Transactions",
            "FIRSTORDERDATE_CUSTOMER" as "First Order Date",
            "FIRSTSALEDATE_CUSTOMER" as "First Sale Date",
            "FIRSTVISIT_CUSTOMER" as "First Visit",
            "GIVEACCESS_CUSTOMER" as "Give Access",
            "GLOBALSUBSCRIPTIONSTATUS_CUSTOMER" as "Global Subscription Status",
            "ID_CUSTOMER" as "ID Customer",
            "ISAUTOGENERATEDREPRESENTINGENTITY_CUSTOMER"
            as "Is Auto Generated Representing Entity",
            "ISBUDGETAPPROVED_CUSTOMER" as "Is Budget Approved",
            "ISINACTIVE_CUSTOMER" as "Is Inactive",
            "ISPERSON_CUSTOMER" as "Is Person",
            "LANGUAGE_CUSTOMER" as "Language",
            "LASTMODIFIEDDATE_CUSTOMER" as "Last Modified Date",
            "LASTORDERDATE_CUSTOMER" as "Last Order Date",
            "LASTSALEDATE_CUSTOMER" as "Last Sale Date",
            "LASTVISIT_CUSTOMER" as "Last Visit",
            "ONCREDITHOLD_CUSTOMER" as "On Credit Hold",
            "OVERDUEBALANCESEARCH_CUSTOMER" as "Overdue Balance Search",
            "PARENT_CUSTOMER" as "Parent",
            "PARTNER_CUSTOMER" as "Partner",
            "PHONE_CUSTOMER" as "Phone",
            "PRECOG_DELTA_KEY_CUSTOMER" as "Precog Delta Key",
            "PRECOG_DELTA_VERSION_CUSTOMER" as "Precog Delta Version",
            "PRICELEVEL_CUSTOMER" as "Price Level",
            "PRINTTRANSACTIONS_CUSTOMER" as "Print Transactions",
            "PROBABILITY_CUSTOMER" as "Probability",
            "RECEIVABLESACCOUNT_CUSTOMER" as "Receivables Account",
            "REPRESENTINGSUBSIDIARY_CUSTOMER" as "Representing Subsidiary",
            "RESALENUMBER_CUSTOMER" as "Resale Number",
            "SALESREP_CUSTOMER" as "Sales Rep",
            "SEARCHSTAGE_CUSTOMER" as "Search Stage",
            "SHIPCOMPLETE_CUSTOMER" as "Ship Complete",
            "SHIPPINGCARRIER_CUSTOMER" as "Shipping Carrier",
            "SHIPPINGITEM_CUSTOMER" as "Shipping Item",
            "TERMS_CUSTOMER" as "Payment Terms",
            "UNBILLEDORDERSSEARCH_CUSTOMER" as "Unbilled Orders Search",
            "URL_CUSTOMER" as "URL",
            "VISITS_CUSTOMER" as "Visits",
            "WEBLEAD_CUSTOMER" as "Weblead"
        from bos_db.bos_net_suite_suite_analytics_connect_9101344.customer
    )

select *
from source
