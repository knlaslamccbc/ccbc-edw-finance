
select

    FTVLOCN_COAS_CODE,
    FTVLOCN_LOCN_CODE,
    FTVLOCN_TITLE,

    FTVLOCN_EFF_DATE,
    FTVLOCN_NCHG_DATE,
    FTVLOCN_STATUS_IND,
    FTVLOCN_TERM_DATE

  

from {{ ref('stg_finance_Location') }} as dim_location

