select 
FTVPROG_COAS_CODE,
FTVPROG_EFF_DATE,
FTVPROG_NCHG_DATE,
FTVPROG_PROG_CODE,
FTVPROG_STATUS_IND,
FTVPROG_TERM_DATE,
FTVPROG_TITLE
from {{ ref('stg_finance_program') }} as dim_program
where
    FTVPROG_STATUS_IND = 'A'         -- ✅ Active only
    AND FTVPROG_TERM_DATE IS NULL    -- ✅ Current records