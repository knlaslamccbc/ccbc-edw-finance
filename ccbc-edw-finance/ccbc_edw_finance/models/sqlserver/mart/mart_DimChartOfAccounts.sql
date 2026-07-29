{{ config(
    materialized='table'
) }}

with coas_history as (

    select
        *,
        lead(FTVCOAS_EFF_DATE) over (
            partition by FTVCOAS_COAS_CODE
            order by FTVCOAS_EFF_DATE
        ) as next_eff_date
    from {{ ref('stg_finance_ChartOfAccounts') }}

)

select

    {{ generate_surrogate_key([
        'FTVCOAS_COAS_CODE',
        'FTVCOAS_EFF_DATE'
    ]) }} as CHART_OF_ACCOUNTS_KEY,

    FTVCOAS_COAS_CODE,
    FTVCOAS_TITLE,

    FTVCOAS_EFF_DATE,

    coalesce(
        dateadd(second, -1, next_eff_date),
        cast('2099-12-31' as datetime)
    ) as FTVCOAS_END_DATE,

    FTVCOAS_NCHG_DATE,
    FTVCOAS_STATUS_IND,
    FTVCOAS_TERM_DATE

    

from coas_history