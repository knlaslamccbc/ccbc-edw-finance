{{ config(
    materialized='view'
) }}

select

    v.FTVVEND_PIDM,

    s.SPRIDEN_ID,

    s.SPRIDEN_LAST_NAME as VENDOR_NAME,

    s.SPRIDEN_ENTITY_IND,

    v.FTVVEND_EFF_DATE,
    v.FTVVEND_TERM_DATE,
    v.FTVVEND_ACTIVITY_DATE

from {{ source('finance_fims','ftvvend') }} v

inner join {{ source('SATURN','spriden') }} s
    on v.FTVVEND_PIDM = s.SPRIDEN_PIDM

where s.SPRIDEN_CHANGE_IND is null