SELECT
  -- 키 / 지역
  t.year_quarter,
  a.district_code,
  a.district_name,
  a.dong_code,
  a.dong_name,
  t.area_code,
  a.area_name,
  a.area_type,

  -- 업종, 점포
  t.industry_code,
  t.industry_name,
  t.total_store_count,
  t.franchise_store_count,
  t.open_store_count,
  t.close_store_count,

  -- 매출 (매출 정보가 없는 가게는 빈 값)
  s.* EXCEPT (year_quarter, area_code, industry_code)
FROM {{ ref('stg_store') }} t
JOIN {{ ref('stg_area') }} a
  ON t.area_code = a.area_code
LEFT JOIN {{ ref('stg_sales') }} s
  ON t.year_quarter = s.year_quarter
 AND t.area_code = s.area_code
 AND t.industry_code = s.industry_code
WHERE t.industry_code LIKE 'CS100%'   -- 외식업 10개 업종