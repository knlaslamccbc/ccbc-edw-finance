{{ config(
    materialized='table'
) }}

with location_history as (

    select
        *,
        lead(FTVLOCN_EFF_DATE) over (
            partition by FTVLOCN_COAS_CODE,
                         FTVLOCN_LOCN_CODE
            order by FTVLOCN_EFF_DATE
        ) as next_eff_date
    from {{ ref('init_DimLocation') }}

)

select

    {{ generate_surrogate_key([
        'FTVLOCN_COAS_CODE',
        'FTVLOCN_LOCN_CODE',
        'FTVLOCN_EFF_DATE'
    ]) }} as LOCATION_KEY,

    FTVLOCN_COAS_CODE,
    FTVLOCN_LOCN_CODE,
    FTVLOCN_TITLE,

    FTVLOCN_EFF_DATE,

    coalesce(
       dateadd(second,-1,next_eff_date),
        cast('2099-12-31' as datetime)
    ) as FTVLOCN_END_DATE,

    FTVLOCN_NCHG_DATE,
    FTVLOCN_STATUS_IND,
    FTVLOCN_TERM_DATE
from location_history

