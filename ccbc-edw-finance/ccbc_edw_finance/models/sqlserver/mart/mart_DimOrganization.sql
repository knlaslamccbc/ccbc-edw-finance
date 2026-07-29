{{ config(
    materialized='table'
) }}

with organization_dedup as (

    select

        FTVORGN_COAS_CODE,
        FTVORGN_ORGN_CODE,
        FTVORGN_TITLE,
        FTVORGN_FMGR_CODE_PIDM,
        FTVORGN_ORGN_CODE_PRED,
        FTVORGN_STATUS_IND,
        FTVORGN_TERM_DATE,
        FTVORGN_NCHG_DATE,
        FTVORGN_EFF_DATE,

        row_number() over (
            partition by
                FTVORGN_COAS_CODE,
                FTVORGN_ORGN_CODE,
                FTVORGN_EFF_DATE
            order by
                FTVORGN_NCHG_DATE desc
        ) as rn

    from {{ ref('init_DimOrganization') }}

),

organization_history as (

    select *
    from organization_dedup
    where rn = 1

),

scd2 as (

    select

        *,

        lead(FTVORGN_EFF_DATE) over (
            partition by
                FTVORGN_COAS_CODE,
                FTVORGN_ORGN_CODE
            order by
                FTVORGN_EFF_DATE
        ) as NEXT_EFF_DATE

    from organization_history

)

select

    {{ generate_surrogate_key([
        'FTVORGN_COAS_CODE',
        'FTVORGN_ORGN_CODE',
        'FTVORGN_EFF_DATE'
    ]) }} as ORGANIZATION_KEY,

    FTVORGN_COAS_CODE,

    FTVORGN_ORGN_CODE,

    concat(
        FTVORGN_ORGN_CODE,
        ' - ',
        FTVORGN_TITLE
    ) as ORGANIZATION_CODE_TITLE,

    FTVORGN_TITLE,

    FTVORGN_FMGR_CODE_PIDM,

    FTVORGN_ORGN_CODE_PRED,

    FTVORGN_EFF_DATE,

    coalesce(
        dateadd(
            second,
            -1,
            NEXT_EFF_DATE
        ),
        cast('2099-12-31' as datetime)
    ) as FTVORGN_END_DATE,

    FTVORGN_STATUS_IND,

    FTVORGN_TERM_DATE,

    FTVORGN_NCHG_DATE,

    case
        when NEXT_EFF_DATE is null then 'Y'
        else 'N'
    end as CURRENT_IND,

    getdate() as DW_CREATED_DATE,

    null as DW_UPDATED_DATE

from scd2