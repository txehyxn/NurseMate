# NurseMate

병원 현장에서 사용하는 오프라인 수액 계산 및 간호 업무 보조 Flutter 앱입니다.

## 약 검색

메인 메뉴의 `약 검색`을 누르면 기본 브라우저에서 약학정보원의 공식
의약품 상세검색 페이지를 엽니다.

`https://health.kr/searchDrug/search_detail.asp`

## 앱 잠금

앱 잠금 비밀번호는 소스에 저장하지 않고 빌드 시 `--dart-define=NURSEMATE_ACCESS_CODE=...`로 주입합니다.

```powershell
C:\dev\flutter\bin\flutter.bat build web `
  --dart-define=NURSEMATE_ACCESS_CODE=YOUR_ACCESS_CODE `
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co `
  --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

- Vercel에 배포할 때는 Project Settings → Environment Variables에 `NURSEMATE_ACCESS_CODE`를
  등록하고, 빌드 명령이 `--dart-define=NURSEMATE_ACCESS_CODE=$NURSEMATE_ACCESS_CODE`를 전달하도록
  설정하거나 위처럼 로컬에서 빌드한 `build/web`을 배포합니다.
- `NURSEMATE_ACCESS_CODE`가 비어 있거나 플레이스홀더(`YOUR_...`)이면 앱 잠금이 비활성화되어
  잠금 화면 없이 앱이 열립니다.
