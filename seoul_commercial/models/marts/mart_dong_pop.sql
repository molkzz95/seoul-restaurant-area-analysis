SELECT
  w.*,
  r.* EXCEPT (year_quarter, dong_code, dong_name)
FROM {{ ref('stg_wrc') }} w
LEFT JOIN {{ ref('stg_repop') }} r
  ON w.year_quarter = r.year_quarter
 AND w.dong_code = r.dong_code