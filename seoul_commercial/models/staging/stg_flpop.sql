SELECT
  CAST(STDR_YYQU_CD AS STRING) AS year_quarter,
  CAST(TRDAR_CD AS STRING)     AS area_code,
  TOT_FLPOP_CO                 AS total_population,
  AGRDE_10_FLPOP_CO            AS age10_population,
  AGRDE_20_FLPOP_CO            AS age20_population,
  AGRDE_30_FLPOP_CO            AS age30_population,
  AGRDE_40_FLPOP_CO            AS age40_population,
  AGRDE_50_FLPOP_CO            AS age50_population,
  AGRDE_60_ABOVE_FLPOP_CO      AS age60plus_population,
  TMZON_11_14_FLPOP_CO         AS t11_14_population
FROM {{ source('raw', 'flpop') }}