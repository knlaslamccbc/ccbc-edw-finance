{{ config(
    materialized='table'
) }}

with program_history as (

    select
        *,
        lead(FTVPROG_EFF_DATE) over (
            partition by FTVPROG_COAS_CODE,
                         FTVPROG_PROG_CODE
            order by FTVPROG_EFF_DATE
        ) as next_eff_date
    from {{ ref('init_DimProgram') }}

)

select

    {{ generate_surrogate_key([
        'FTVPROG_COAS_CODE',
        'FTVPROG_PROG_CODE',
        'FTVPROG_EFF_DATE'
    ]) }} as PROGRAM_KEY,

    FTVPROG_COAS_CODE,
    FTVPROG_PROG_CODE,
    FTVPROG_TITLE,

    FTVPROG_EFF_DATE,

    coalesce(
       dateadd(second,-1,next_eff_date),
        cast('2099-12-31' as datetime)
    ) as FTVPROG_END_DATE,

    FTVPROG_STATUS_IND,
    FTVPROG_TERM_DATE,
    FTVPROG_NCHG_DATE

from program_history