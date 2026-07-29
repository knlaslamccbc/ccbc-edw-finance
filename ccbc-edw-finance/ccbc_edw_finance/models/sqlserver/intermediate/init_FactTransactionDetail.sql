{{ config(materialized='view') }}

select

    FGBTRND_ACTIVITY_DATE as transaction_date,

    FGBTRND_DOC_CODE as document_number,

    FGBTRND_FSYR_CODE as fiscal_year,

    FGBTRND_POSTING_PERIOD as fiscal_period,

    FGBTRND_FUND_CODE as fund_code,
    
    FGBTRND_COAS_CODE as Coas_code,

    FGBTRND_ORGN_CODE as organization_code,

    FGBTRND_ACCT_CODE as account_code,

    FGBTRND_PROG_CODE as program_code,

    FGBTRND_ACTV_CODE as activity_code,

    FGBTRND_LOCN_CODE as location_code,

    FGBTRND_TRANS_AMT as transaction_amount,

    FGBTRND_DR_CR_IND as debit_credit_indicator,

    FGBTRND_PROC_CODE as process_code

from {{ ref('stg_finance_transaction_detail') }}