
SELECT
    -- ✅ PRIMARY KEY
    FTVATYP_COAS_CODE     AS coas_code_key,
    FTVATYP_ATYP_CODE     AS atyp_code_key,

    -- ✅ BUSINESS ATTRIBUTES
    FTVATYP_TITLE         AS atyp_title,
    FTVATYP_INTERNAL_ATYP_CODE AS internal_atyp_code,
    FTVATYP_NORMAL_BAL    AS normal_balance,
    FTVATYP_STATUS_IND    AS status,

    -- ✅ HIERARCHY (optional)
    FTVATYP_ATYP_CODE_PRED AS parent_atyp_code,

    -- ✅ DATE VALIDITY
    FTVATYP_EFF_DATE      AS eff_date,
    FTVATYP_TERM_DATE     AS term_date,
    FTVATYP_NCHG_DATE     AS nchg_date,

    -- ✅ METADATA
    FTVATYP_SURROGATE_ID  AS surrogate_id,
    FTVATYP_VERSION       AS version,
    FTVATYP_DATA_ORIGIN   AS data_origin

FROM {{ ref('stg_finance_accounttype') }}


