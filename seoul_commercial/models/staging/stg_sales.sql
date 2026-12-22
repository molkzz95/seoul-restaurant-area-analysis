SELECT
  CAST(STDR_YYQU_CD AS STRING) AS year_quarter,
  CAST(TRDAR_CD AS STRING)     AS area_code,
  SVC_INDUTY_CD                AS industry_code,

  -- 매출 총계
  THSMON_SELNG_AMT             AS sales_amount,
  THSMON_SELNG_CO              AS sales_count,

  -- 주중·주말 매출액
  MDWK_SELNG_AMT               AS weekday_sales_amount,
  WKEND_SELNG_AMT              AS weekend_sales_amount,

  -- 요일별 매출액
  MON_SELNG_AMT                AS mon_sales_amount,
  TUES_SELNG_AMT               AS tue_sales_amount,
  WED_SELNG_AMT                AS wed_sales_amount,
  THUR_SELNG_AMT               AS thu_sales_amount,
  FRI_SELNG_AMT                AS fri_sales_amount,
  SAT_SELNG_AMT                AS sat_sales_amount,
  SUN_SELNG_AMT                AS sun_sales_amount,

  -- 시간대별 매출액
  TMZON_00_06_SELNG_AMT        AS t00_06_sales_amount,
  TMZON_06_11_SELNG_AMT        AS t06_11_sales_amount,
  TMZON_11_14_SELNG_AMT        AS t11_14_sales_amount,
  TMZON_14_17_SELNG_AMT        AS t14_17_sales_amount,
  TMZON_17_21_SELNG_AMT        AS t17_21_sales_amount,
  TMZON_21_24_SELNG_AMT        AS t21_24_sales_amount,

  -- 성별·연령대별 매출액
  ML_SELNG_AMT                 AS male_sales_amount,
  FML_SELNG_AMT                AS female_sales_amount,
  AGRDE_10_SELNG_AMT           AS age10_sales_amount,
  AGRDE_20_SELNG_AMT           AS age20_sales_amount,
  AGRDE_30_SELNG_AMT           AS age30_sales_amount,
  AGRDE_40_SELNG_AMT           AS age40_sales_amount,
  AGRDE_50_SELNG_AMT           AS age50_sales_amount,
  AGRDE_60_ABOVE_SELNG_AMT     AS age60plus_sales_amount,

  -- 주중·주말 매출 건수
  MDWK_SELNG_CO                AS weekday_sales_count,
  WKEND_SELNG_CO               AS weekend_sales_count,

  -- 요일별 매출 건수
  MON_SELNG_CO                 AS mon_sales_count,
  TUES_SELNG_CO                AS tue_sales_count,
  WED_SELNG_CO                 AS wed_sales_count,
  THUR_SELNG_CO                AS thu_sales_count,
  FRI_SELNG_CO                 AS fri_sales_count,
  SAT_SELNG_CO                 AS sat_sales_count,
  SUN_SELNG_CO                 AS sun_sales_count,

  -- 시간대별 매출 건수
  TMZON_00_06_SELNG_CO         AS t00_06_sales_count,
  TMZON_06_11_SELNG_CO         AS t06_11_sales_count,
  TMZON_11_14_SELNG_CO         AS t11_14_sales_count,
  TMZON_14_17_SELNG_CO         AS t14_17_sales_count,
  TMZON_17_21_SELNG_CO         AS t17_21_sales_count,
  TMZON_21_24_SELNG_CO         AS t21_24_sales_count,

  -- 성별·연령대별 매출 건수
  ML_SELNG_CO                  AS male_sales_count,
  FML_SELNG_CO                 AS female_sales_count,
  AGRDE_10_SELNG_CO            AS age10_sales_count,
  AGRDE_20_SELNG_CO            AS age20_sales_count,
  AGRDE_30_SELNG_CO            AS age30_sales_count,
  AGRDE_40_SELNG_CO            AS age40_sales_count,
  AGRDE_50_SELNG_CO            AS age50_sales_count,
  AGRDE_60_ABOVE_SELNG_CO      AS age60plus_sales_count
FROM {{ source('raw', 'sales') }}