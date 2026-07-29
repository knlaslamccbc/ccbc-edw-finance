
{{ config(
    materialized='table'
) }}

with account_history as (

    select
        *,
        lead(FTVACCT_EFF_DATE) over (
            partition by FTVACCT_COAS_CODE,
                         FTVACCT_ACCT_CODE
            order by FTVACCT_EFF_DATE
        ) as next_eff_date
    from {{ ref('init_DimAccount') }}

)

select

    {{ generate_surrogate_key([
        'FTVACCT_COAS_CODE',
        'FTVACCT_ACCT_CODE',
        'FTVACCT_EFF_DATE'
    ]) }} as ACCOUNT_KEY,

    FTVACCT_COAS_CODE,
    FTVACCT_ACCT_CODE,

    FTVACCT_TITLE,
    FTVACCT_ATYP_CODE,
    FTVACCT_NORMAL_BAL,
    FTVACCT_STATUS_IND,

    FTVACCT_ACCT_CODE_PRED,

    FTVACCT_EFF_DATE,

    coalesce(
        dateadd(second,-1,next_eff_date),
        cast('2099-12-31' as datetime)
    ) as FTVACCT_END_DATE,

    FTVACCT_TERM_DATE,
    FTVACCT_NCHG_DATE,
    
case
    when upper(FTVACCT_TITLE) like '%SALAR%'
      or upper(FTVACCT_TITLE) like '%WAGE%'
      or upper(FTVACCT_TITLE) like '%PAYROLL%'
    then 'Y'
    else 'N'
end as SALARY_ACCOUNT_IND,

case
    when upper(FTVACCT_TITLE) like '%FRINGE%'
      or upper(FTVACCT_TITLE) like '%BENEFIT%'
    then 'Y'
    else 'N'
end as BENEFIT_ACCOUNT_IND


from account_history