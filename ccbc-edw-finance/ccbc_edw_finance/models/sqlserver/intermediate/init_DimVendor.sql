{{ config(
    materialized='view'
) }}

select

    FTVVEND_PIDM,

    SPRIDEN_ID,

    VENDOR_NAME,

    SPRIDEN_ENTITY_IND,

    FTVVEND_EFF_DATE,

    FTVVEND_TERM_DATE,

    FTVVEND_ACTIVITY_DATE

from {{ ref('stg_finance_Vendor') }}