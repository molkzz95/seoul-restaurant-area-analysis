SELECT
  CAST(TRDAR_CD AS STRING)   AS area_code,
  TRDAR_CD_NM                AS area_name,
  TRDAR_SE_CD_NM             AS area_type,
  CAST(SIGNGU_CD AS STRING)  AS district_code,
  SIGNGU_CD_NM               AS district_name,
  CAST(ADSTRD_CD AS STRING)  AS dong_code,
  ADSTRD_CD_NM               AS dong_name
FROM {{ source('raw', 'area') }}