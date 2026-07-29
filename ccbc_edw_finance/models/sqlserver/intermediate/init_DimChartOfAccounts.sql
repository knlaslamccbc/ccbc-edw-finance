select
FTVCOAS_COAS_CODE,
FTVCOAS_EFF_DATE,
FTVCOAS_NCHG_DATE,
FTVCOAS_STATUS_IND,
FTVCOAS_TERM_DATE,
FTVCOAS_TITLE


from {{ ref('stg_finance_ChartOfAccounts') }} as dim_chart_of_accounts