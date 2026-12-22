-- GCS 버킷의 원본 CSV 6개를 BigQuery 테이블로 로드
-- 새 데이터셋(seoul_commercial_raw)에만 쓰고, 다시 실행해도 행이 두 배가 되지 않게 OVERWRITE를 사용

CREATE SCHEMA IF NOT EXISTS `da17-parkchanjoo-gcp.seoul_commercial_raw`
OPTIONS (location = 'asia-northeast3');

LOAD DATA OVERWRITE `da17-parkchanjoo-gcp.seoul_commercial_raw.area`
FROM FILES (format = 'CSV', skip_leading_rows = 1, uris = ['gs://seoul-commercial-pcj/raw/area.csv']);

LOAD DATA OVERWRITE `da17-parkchanjoo-gcp.seoul_commercial_raw.store`
FROM FILES (format = 'CSV', skip_leading_rows = 1, uris = ['gs://seoul-commercial-pcj/raw/store.csv']);

LOAD DATA OVERWRITE `da17-parkchanjoo-gcp.seoul_commercial_raw.sales`
FROM FILES (format = 'CSV', skip_leading_rows = 1, uris = ['gs://seoul-commercial-pcj/raw/sales.csv']);

LOAD DATA OVERWRITE `da17-parkchanjoo-gcp.seoul_commercial_raw.flpop`
FROM FILES (format = 'CSV', skip_leading_rows = 1, uris = ['gs://seoul-commercial-pcj/raw/flpop.csv']);

LOAD DATA OVERWRITE `da17-parkchanjoo-gcp.seoul_commercial_raw.wrc`
FROM FILES (format = 'CSV', skip_leading_rows = 1, uris = ['gs://seoul-commercial-pcj/raw/wrc.csv']);

LOAD DATA OVERWRITE `da17-parkchanjoo-gcp.seoul_commercial_raw.repop`
FROM FILES (format = 'CSV', skip_leading_rows = 1, uris = ['gs://seoul-commercial-pcj/raw/repop.csv']);
