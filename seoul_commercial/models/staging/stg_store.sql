SELECT
  CAST(STDR_YYQU_CD AS STRING) AS year_quarter,
  CAST(TRDAR_CD AS STRING)     AS area_code,
  SVC_INDUTY_CD                AS industry_code,
  SVC_INDUTY_CD_NM             AS industry_name,
  SIMILR_INDUTY_STOR_CO        AS total_store_count,
  FRC_STOR_CO                  AS franchise_store_count,
  OPBIZ_STOR_CO                AS open_store_count,
  CLSBIZ_STOR_CO               AS close_store_count
FROM {{ source('raw', 'store') }}