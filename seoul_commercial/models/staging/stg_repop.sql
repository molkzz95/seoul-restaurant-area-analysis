SELECT
  CAST(STDR_YYQU_CD AS STRING) AS year_quarter,
  CAST(ADSTRD_CD AS STRING)    AS dong_code,
  ADSTRD_CD_NM                 AS dong_name,
  * EXCEPT (STDR_YYQU_CD, ADSTRD_CD, ADSTRD_CD_NM)
FROM {{ source('raw', 'repop') }}