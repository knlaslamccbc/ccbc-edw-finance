 




select
    fgbopal_coas_code,
    fgbopal_fsyr_code,
    fgbopal_fund_code,
    fgbopal_acct_code,
    fgbopal_orgn_code,
    fgbopal_prog_code,
    fgbopal_actv_code,
    fgbopal_locn_code,

    fgbopal_14_adopt_bud,
    fgbopal_14_bud_adjt,
    fgbopal_14_ytd_actv,
    fgbopal_14_encumb,
    fgbopal_14_bud_rsrv,
    fgbopal_14_acctd_bud,
    fgbopal_14_temp_bud,
    fgbopal_14_grant_actv,

    fgbopal_activity_date

from {{ ref('stg_finance_Budget') }}

where FGBOPAL_FSYR_CODE is not null
  and (
        coalesce(FGBOPAL_14_ACCTD_BUD,0) <> 0
     or coalesce(FGBOPAL_14_YTD_ACTV,0) <> 0
     or coalesce(FGBOPAL_14_ENCUMB,0) <> 0
      )

