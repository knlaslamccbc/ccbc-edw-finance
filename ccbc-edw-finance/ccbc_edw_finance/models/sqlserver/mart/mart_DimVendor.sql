{{ config(
    materialized='table'
) }}

select

    cast(
    hashbytes(
        'SHA2_256',
        cast(FTVVEND_PIDM as varchar(50))
    ) as varbinary(32)
) as VENDOR_KEY,

    FTVVEND_PIDM as VENDOR_PIDM,

    SPRIDEN_ID as VENDOR_ID,

    VENDOR_NAME,
    SPRIDEN_ENTITY_IND,

    FTVVEND_EFF_DATE,

    coalesce(
        FTVVEND_TERM_DATE,
        cast('2099-12-31' as datetime)
    ) as FTVVEND_END_DATE,

    case
        when FTVVEND_TERM_DATE is null then 'Y'
        else 'N'
    end as CURRENT_IND,

    getdate() as DW_CREATED_DATE

from {{ ref('init_DimVendor') }}