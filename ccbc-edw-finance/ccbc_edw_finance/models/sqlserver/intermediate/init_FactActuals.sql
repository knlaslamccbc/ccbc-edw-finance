{{ config(
    materialized='view'
) }}

select

    FGBTRND_ACTIVITY_DATE,

    FGBTRND_COAS_CODE,
    FGBTRND_FSYR_CODE,

    FGBTRND_FUND_CODE,
    FGBTRND_ORGN_CODE,
    FGBTRND_ACCT_CODE,
    FGBTRND_PROG_CODE,
    FGBTRND_ACTV_CODE,
    FGBTRND_LOCN_CODE,

    FGBTRND_DOC_CODE,
    FGBTRND_DOC_SEQ_CODE,

    FGBTRND_ITEM_NUM,
    FGBTRND_SEQ_NUM,

    FGBTRND_POSTING_PERIOD,

    FGBTRND_TRANS_AMT,

    case
        when FGBTRND_DR_CR_IND = 'D'
        then FGBTRND_TRANS_AMT
        else 0
    end as DEBIT_AMOUNT,

    case
        when FGBTRND_DR_CR_IND = 'C'
        then FGBTRND_TRANS_AMT
        else 0
    end as CREDIT_AMOUNT,

    FGBTRND_DR_CR_IND,

    FGBTRND_LEDGER_IND,

    FGBTRND_USER_ID,

    FGBTRND_REVERSAL_IND

from {{ ref('stg_finance_FactActuals') }}

where coalesce(FGBTRND_REVERSAL_IND,'N') <> 'Y'