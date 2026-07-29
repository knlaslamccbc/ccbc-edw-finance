{{ config(
    materialized='table'
) }}

select

    d.DATE_KEY,

    ca.CHART_OF_ACCOUNTS_KEY,
    f.FUND_KEY,
    o.ORGANIZATION_KEY,
    a.ACCOUNT_KEY,
    p.PROGRAM_KEY,
    l.LOCATION_KEY,

    t.FGBTRND_COAS_CODE,
    t.FGBTRND_FSYR_CODE,

    t.FGBTRND_FUND_CODE,
    t.FGBTRND_ORGN_CODE,
    t.FGBTRND_ACCT_CODE,
    t.FGBTRND_PROG_CODE,
    t.FGBTRND_ACTV_CODE,
    t.FGBTRND_LOCN_CODE,

    t.FGBTRND_DOC_CODE,
    t.FGBTRND_DOC_SEQ_CODE,

    t.FGBTRND_ITEM_NUM,
    t.FGBTRND_SEQ_NUM,

    t.FGBTRND_POSTING_PERIOD,

    t.FGBTRND_DR_CR_IND,

    t.FGBTRND_TRANS_AMT as ACTUAL_AMOUNT,

    case
        when t.FGBTRND_DR_CR_IND = 'D'
        then t.FGBTRND_TRANS_AMT
        else 0
    end as DEBIT_AMOUNT,

    case
        when t.FGBTRND_DR_CR_IND = 'C'
        then t.FGBTRND_TRANS_AMT
        else 0
    end as CREDIT_AMOUNT,

    t.FGBTRND_ACTIVITY_DATE,

    t.FGBTRND_USER_ID,
    t.FGBTRND_LEDGER_IND,

    getdate() as DW_CREATED_DATE,
    null as DW_UPDATED_DATE

from {{ ref('init_FactActuals') }} t

left join {{ ref('mart_DimDate') }} d
    on cast(t.FGBTRND_ACTIVITY_DATE as date) = d.CALENDAR_DATE

left join {{ ref('mart_DimFund') }} f
    on t.FGBTRND_COAS_CODE = f.FTVFUND_COAS_CODE
   and t.FGBTRND_FUND_CODE = f.FTVFUND_FUND_CODE
   and t.FGBTRND_ACTIVITY_DATE >= f.FTVFUND_EFF_DATE
   and t.FGBTRND_ACTIVITY_DATE <= f.FTVFUND_END_DATE

left join {{ ref('mart_DimOrganization') }} o
    on t.FGBTRND_COAS_CODE = o.FTVORGN_COAS_CODE
   and t.FGBTRND_ORGN_CODE = o.FTVORGN_ORGN_CODE
   and t.FGBTRND_ACTIVITY_DATE >= o.FTVORGN_EFF_DATE
   and t.FGBTRND_ACTIVITY_DATE <= o.FTVORGN_END_DATE

left join {{ ref('mart_DimAccount') }} a
    on t.FGBTRND_COAS_CODE = a.FTVACCT_COAS_CODE
   and t.FGBTRND_ACCT_CODE = a.FTVACCT_ACCT_CODE
   and t.FGBTRND_ACTIVITY_DATE >= a.FTVACCT_EFF_DATE
   and t.FGBTRND_ACTIVITY_DATE <= a.FTVACCT_END_DATE

left join {{ ref('mart_DimProgram') }} p
    on t.FGBTRND_COAS_CODE = p.FTVPROG_COAS_CODE
   and t.FGBTRND_PROG_CODE = p.FTVPROG_PROG_CODE
   and t.FGBTRND_ACTIVITY_DATE >= p.FTVPROG_EFF_DATE
   and t.FGBTRND_ACTIVITY_DATE <= p.FTVPROG_END_DATE

left join {{ ref('mart_DimLocation') }} l
    on t.FGBTRND_COAS_CODE = l.FTVLOCN_COAS_CODE
   and t.FGBTRND_LOCN_CODE = l.FTVLOCN_LOCN_CODE
   and t.FGBTRND_ACTIVITY_DATE >= l.FTVLOCN_EFF_DATE
   and t.FGBTRND_ACTIVITY_DATE <= l.FTVLOCN_END_DATE

left join {{ ref('mart_DimChartOfAccounts') }} ca
    on t.FGBTRND_COAS_CODE = ca.FTVCOAS_COAS_CODE
   and t.FGBTRND_ACTIVITY_DATE >= ca.FTVCOAS_EFF_DATE
   and t.FGBTRND_ACTIVITY_DATE <= ca.FTVCOAS_END_DATE