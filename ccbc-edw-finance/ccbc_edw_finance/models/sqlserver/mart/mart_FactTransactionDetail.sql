{{ config(
    materialized='table'
) }}

select

    {{ generate_surrogate_key([
        't.document_number',
        't.transaction_date',
        't.organization_code',
        't.account_code'
    ]) }} as TRANSACTION_KEY,

    dd.DATE_KEY,
    df.FUND_KEY,
    org.ORGANIZATION_KEY,
    acct.ACCOUNT_KEY,
    prog.PROGRAM_KEY,

    t.transaction_date,
    t.document_number,
    t.Coas_code,
    t.fund_code,
    t.organization_code,
    t.account_code,
    t.program_code,
    t.activity_code,
    t.location_code,

    t.fiscal_year,
    t.fiscal_period,

    t.transaction_amount,
    t.debit_credit_indicator,
    t.process_code,

    getdate() as DW_CREATED_DATE

from {{ ref('init_FactTransactionDetail') }} t

left join {{ ref('mart_DimFund') }} df
    on t.coas_code = df.FTVFUND_COAS_CODE
   and t.fund_code = df.FTVFUND_FUND_CODE
   and t.transaction_date >= df.FTVFUND_EFF_DATE
   and t.transaction_date <= df.FTVFUND_END_DATE

left join {{ ref('mart_DimOrganization') }} org
    on t.organization_code = org.FTVORGN_ORGN_CODE
   and t.coas_code = org.FTVORGN_COAS_CODE
   and t.transaction_date >= org.FTVORGN_EFF_DATE
   and t.transaction_date <= org.FTVORGN_END_DATE

left join {{ ref('mart_DimAccount') }} acct
    on t.account_code = acct.FTVACCT_ACCT_CODE
   and t.coas_code = acct.FTVACCT_COAS_CODE
   and t.transaction_date >= acct.FTVACCT_EFF_DATE
   and t.transaction_date <= acct.FTVACCT_END_DATE

left join {{ ref('mart_DimProgram') }} prog
    on t.program_code = prog.FTVPROG_PROG_CODE
   and t.coas_code = prog.FTVPROG_COAS_CODE
   and t.transaction_date >= prog.FTVPROG_EFF_DATE
   and t.transaction_date <= prog.FTVPROG_END_DATE

left join {{ ref('mart_DimDate') }} dd
    on cast(t.transaction_date as date) = dd.CALENDAR_DATE

where t.transaction_date >= dateadd(year,-5,getdate())