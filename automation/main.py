# 서울 상권 API 자동 수집 함수 (Cloud Run 함수)
# Scheduler가 호출하면
#   (1) Secret Manager에서 인증키를 읽고
#   (2) 서울 API에서 한 분기 데이터를 받아
#   (3) GCS 버킷에 CSV로 저장한다.
import csv
import io
import time

import functions_framework
import google.auth
import requests
from google.cloud import secretmanager, storage

BUCKET = "seoul-commercial-pcj"
FOLDER = "raw"                          # 버킷 안에서 저장할 폴더
SECRET = "seoul_commercial_api_key"     # Secret Manager에 만든 비밀 이름
QUARTER = "20262"                       # 수집할 분기 (새 분기가 나오면 여기만 수정)

# 저장할 파일 이름: 서울 API 서비스 ID
SERVICES = {
    "store": "VwsmTrdarStorQq",         # 점포
    "sales": "VwsmTrdarSelngQq",        # 추정매출
    "flpop": "VwsmTrdarFlpopQq",        # 유동인구
    "wrc": "VwsmAdstrdWrcPopltnW",      # 직장인구 (행정동)
    "repop": "VwsmAdstrdRepopW",        # 상주인구 (행정동)
}


def get_api_key():
    """Secret Manager에서 인증키를 읽는다."""
    project = google.auth.default()[1]
    client = secretmanager.SecretManagerServiceClient()
    name = f"projects/{project}/secrets/{SECRET}/versions/latest"
    return client.access_secret_version(name=name).payload.data.decode().strip()


def fetch_page(key, service, start, end, quarter):
    """최대 1,000건을 받는다. 연결 오류가 나면 3번까지 시도한다."""
    url = f"http://openapi.seoul.go.kr:8088/{key}/json/{service}/{start}/{end}/{quarter}/"
    for attempt in range(3):
        try:
            res = requests.get(url, timeout=(10, 30))   # 연결 10초, 응답 30초
            res.raise_for_status()
            data = res.json()
            break
        except (requests.exceptions.RequestException, ValueError) as e:
            # 오류 내용에는 인증키가 든 주소가 있어서 종류만 남긴다
            error = type(e).__name__
            time.sleep(3)
    else:
        raise RuntimeError(f"{start}~{end} 요청 실패 ({error})")

    # 정상 응답에는 서비스명이 들어 있음 (없으면 인증키 오류, 데이터 없음 등)
    if service not in data:
        result = data.get("RESULT", {})
        raise RuntimeError(f"API 오류: {result.get('CODE')} {result.get('MESSAGE')}")
    return data[service]


def fetch_all(key, service, quarter):
    """한 분기 데이터를 1,000건씩 끝까지 받는다."""
    rows = []
    start = 1
    while True:
        end = start + 999
        body = fetch_page(key, service, start, end, quarter)
        rows.extend(body["row"])
        if end >= body["list_total_count"]:
            break
        start = end + 1

    # 상주인구 API는 분기 값이 적용되지 않아서 필요한 분기만 남긴다
    rows = [r for r in rows if str(r["STDR_YYQU_CD"]) == quarter]
    if not rows:
        raise RuntimeError(f"{quarter} 분기 데이터 없음")
    return rows


def to_csv(rows):
    buf = io.StringIO()
    writer = csv.DictWriter(buf, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
    return buf.getvalue()


@functions_framework.http
def collect_seoul_data(request):
    """Scheduler가 호출하는 시작 함수: 수집 → GCS 저장"""
    key = get_api_key()
    bucket = storage.Client().bucket(BUCKET)

    saved, errors = [], []
    for name, service in SERVICES.items():
        try:
            rows = fetch_all(key, service, QUARTER)
        except RuntimeError as e:
            errors.append(f"{name}: {e}")   # 끝까지 못 받은 데이터는 저장하지 않는다
            continue

        path = f"{FOLDER}/{name}_{QUARTER}.csv"
        bucket.blob(path).upload_from_string(to_csv(rows), content_type="text/csv")
        saved.append(f"{path}: {len(rows)}행")

    print("저장:", saved, "/ 오류:", errors)     # Cloud Run 로그에서 확인

    # 하나라도 실패하면 500을 돌려줘서 Scheduler에 실패로 표시되게 한다
    return {"saved": saved, "errors": errors}, (500 if errors else 200)
