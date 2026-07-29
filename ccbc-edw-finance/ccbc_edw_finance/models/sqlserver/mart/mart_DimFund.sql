{{
    config(
        materialized='table'
    )
}}

{{ config(materialized='table') }}

with fund_history as (

    select
        *,
        lead(FTVFUND_EFF_DATE) over (
            partition by FTVFUND_FUND_CODE
            order by FTVFUND_EFF_DATE
        ) as next_eff_date
    from {{ ref('init_DimFund') }}

)

select

    {{ generate_surrogate_key([
        'FTVFUND_COAS_CODE',
        'FTVFUND_FUND_CODE',
        'FTVFUND_EFF_DATE'
    ]) }} as FUND_KEY,

    FTVFUND_COAS_CODE,
    FTVFUND_FUND_CODE,
    FTVFUND_FTYP_CODE,
    FTVFUND_TITLE,

    FTVFUND_EFF_DATE,

    coalesce(
      dateadd(second,-1,next_eff_date),
        cast('2099-12-31' as datetime)
    ) as FTVFUND_END_DATE,

    FTVFUND_STATUS_IND,
    FTVFUND_TERM_DATE
from fund_history