WITH food AS (      -- 동 × 업종: 매장 수, 개업, 폐업
  SELECT
    district_name, dong_code, dong_name, industry_name,
    SUM(total_store_count) / 4 AS same_store_count,
    SUM(open_store_count)      AS open_count,
    SUM(close_store_count)     AS close_count,
    SAFE_DIVIDE(SUM(close_store_count), SUM(total_store_count)) AS close_rate
  FROM {{ ref('mart_food_base') }}
  WHERE year_quarter IN ('20253', '20254', '20261', '20262')
    AND area_type != '관광특구'
  GROUP BY district_name, dong_code, dong_name, industry_name
),
supply AS (         -- 동: 식재료 가게
  SELECT
    a.district_name, a.dong_code,
    SUM(IF(t.industry_name = '청과상',     t.total_store_count, 0)) / 4 AS veg_store_count,
    SUM(IF(t.industry_name = '육류판매',   t.total_store_count, 0)) / 4 AS meat_store_count,
    SUM(IF(t.industry_name = '수산물판매', t.total_store_count, 0)) / 4 AS fish_store_count
  FROM {{ ref('stg_store') }} t
  JOIN {{ ref('stg_area') }} a ON t.area_code = a.area_code
  WHERE t.year_quarter IN ('20253', '20254', '20261', '20262')
    AND a.area_type != '관광특구'
  GROUP BY a.district_name, a.dong_code
),
people AS (         -- 동: 유동인구, 나이대
  SELECT
    a.district_name, a.dong_code,
    SUM(f.total_population) / 4 AS avg_population,
    SAFE_DIVIDE(SUM(f.age10_population), SUM(f.total_population)) AS pop_10_share,
    SAFE_DIVIDE(SUM(f.age20_population), SUM(f.total_population)) AS pop_20_share,
    SAFE_DIVIDE(SUM(f.age30_population), SUM(f.total_population)) AS pop_30_share,
    SAFE_DIVIDE(SUM(f.age40_population), SUM(f.total_population)) AS pop_40_share,
    SAFE_DIVIDE(SUM(f.age50_population), SUM(f.total_population)) AS pop_50_share,
    SAFE_DIVIDE(SUM(f.age60plus_population), SUM(f.total_population)) AS pop_60plus_share
  FROM {{ ref('stg_flpop') }} f
  JOIN {{ ref('stg_area') }} a ON f.area_code = a.area_code
  WHERE f.year_quarter IN ('20253', '20254', '20261', '20262')
    AND a.area_type != '관광특구'
  GROUP BY a.district_name, a.dong_code
)
SELECT *
FROM food
LEFT JOIN supply USING (district_name, dong_code)
LEFT JOIN people USING (district_name, dong_code)