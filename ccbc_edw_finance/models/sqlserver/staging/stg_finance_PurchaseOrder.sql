{{ config(
    schema='staging',
    materialized='view'
) }}

with pohd as (

    select *
    from {{ source('finance_fims', 'fpbpohd') }}

),

podt as (

    select *
    from {{ source('finance_fims', 'fprpodt') }}

),

poda as (

    select *
    from {{ source('finance_fims', 'fprpoda') }}

)

select

    h.FPBPOHD_CODE,
    h.FPBPOHD_PO_DATE,
    h.FPBPOHD_POST_DATE,
    h.FPBPOHD_VEND_PIDM,
    h.FPBPOHD_COAS_CODE,
    h.FPBPOHD_ORGN_CODE,

    h.FPBPOHD_APPR_IND,
    h.FPBPOHD_CLOSED_IND,
    h.FPBPOHD_CANCEL_IND,
    h.FPBPOHD_COMPLETE_IND,

    d.FPRPODT_ITEM,
    d.FPRPODT_COMM_CODE,
    d.FPRPODT_COMM_DESC,

    d.FPRPODT_QTY,
    d.FPRPODT_UNIT_PRICE,
    d.FPRPODT_EXT_AMT,
    d.FPRPODT_LIQ_AMT,
    d.FPRPODT_BO_REMAIN_BAL,

    a.FPRPODA_SEQ_NUM,

    a.FPRPODA_AMT,
    a.FPRPODA_ENCB_ADJT_AMT,

    a.FPRPODA_COAS_CODE,
    a.FPRPODA_FUND_CODE,
    a.FPRPODA_ORGN_CODE,
    a.FPRPODA_ACCT_CODE,
    a.FPRPODA_PROG_CODE,
    a.FPRPODA_ACTV_CODE,
    a.FPRPODA_LOCN_CODE,
    a.FPRPODA_PROJ_CODE,

    h.FPBPOHD_ACTIVITY_DATE

from pohd h

inner join podt d
    on h.FPBPOHD_CODE = d.FPRPODT_POHD_CODE

inner join poda a
    on d.FPRPODT_POHD_CODE = a.FPRPODA_POHD_CODE
   and d.FPRPODT_ITEM = a.FPRPODA_ITEM