# TTOKDDI OFFICE (똑띠 비서실)

영주 님의 개인 대시보드. 순수 HTML/CSS/JS 한 파일(v2.0)로 동작하며 빌드·외부 CDN 없이 자체 완결됩니다.

## 구성 (v2.0 — 2026-12-27 개편)
- 탭 6개: ① 오늘 ② 주식 ③ 문화 ④ 보관함 ⑤ 영어 노트 ⑥ 사주
  - 서브토글(탭바 바로 아래, 해당 탭에서만): 보관함 → [장소 | 물건] · 사주 → [공부 노트 | 사주 보기]
- ① 오늘: 날씨·날짜·오늘 일정·다음 일정 + `WORK_KEY` 핵심 업무 + `BRIEF` 모닝 브리프(개조식 한 줄 불릿, 시세 항목 없음) + `DECISIONS` 결정 대기 + 2026 성과 갈무리(`MANDOL:FIXED-RES review`, 옛 업무 탭에서 이동). `WORK` 전체는 '업무 진행 현황 전체 보기' 접힘 안. 시세·지수는 오늘 탭에서 빼고 주식 탭에 모음(`TODAY`에 chip[0]==="시장" 항목이 와도 렌더에서 제외).
- ② 주식: 맨 위 '오늘의 액션'(`ACTIONS` — act/why/now) → '파는 시점'(각 `STOCKS[].sell`) → '앞으로 사면 좋을 것'(`WATCH` + 2027 관심 섹터 + 운용 원칙) → '지수 읽기'(`MARKET` 수치 + `INDEX_READ` 의미·액션·해설) + 함께 보는 지표 + 거시 흐름×섹터 레이더 → '보유 종목'(평단 대비 %·20일 σ·RSI·20일선 이격률·행동 판단).
- ③ 문화: `CULTURE`(금요 12:00 주간 문화 브리핑 최신 회차 — updated/source/next + groups) + 저장한 공연·전시 5곳(`PLACES`의 cats:"culture"를 여기에 표시).
- ④ 보관함: [장소 | 물건]. 장소는 `PLACES`(cats food/wine/stay; `addr`=내비 붙여넣기용 주소, 카드마다 '주소 복사' 버튼) + 종류·지역 칩 + 초성·다중 키워드 검색·`<mark>` 하이라이트. 물건은 와인 취향 카드 + `GOODS`(와인 상시·추천 풀·식재료) — 검색 지원. 공연·전시(cats:"culture")는 문화 탭으로 이동.
- ⑤ 영어 노트: `EN` 배열(날짜·주제별 표현), 유형 필터·검색·복습 체크(`mandol.office.english.v1`)·듣기. `Alt Tab Read` 고정 카드(`MANDOL:FIXED-RES alttabread`)·추천 원서 4권(`MANDOL:FIXED-RES alttabread-recs`)·헤더 서재 버튼(`MANDOL:FIXED-RES alttabread-button`) 유지.
- ⑥ 사주: [공부 노트 | 사주 보기]. 공부 노트는 `SAJU` 배열(7단계 로드맵·카드·필터·검색·`mandol.office.sajuChecks`). 사주 보기는 브라우저에서 만세력 계산(한국천문연구원 KASI 24절기·음양력 — `work/saju-match-src`의 data.js/engine.js를 인라인): 내 사주(`mandol.office.sajuMe`)·추가한 사람(`mandol.office.sajuPeople`)을 **localStorage에만** 저장, 원국·십성·오행·지장간·12운성·납음·관계·대운·세운 표, 요약 텍스트 복사 버튼, 양력/음력(윤달)·시간 모름·성별(대운 순행·역행) 입력 지원. 공개 HTML에는 개인 생년월일·원국을 넣지 않습니다.
- 결정 대기 체크(`mandol.office.decisions.v1`)·테마(`mandol.office.theme`, 기본 라이트)는 이 브라우저에만 저장됩니다.
  색은 `:root`(라이트)와 `[data-theme="dark"]` 두 블록의 CSS 변수만 고치면 전체에 반영됩니다.
- 데이터 배열: `TODAY`, `UPCOMING`, `BRIEF`, `DECISIONS`, `WORK_KEY`, `ACTIONS`, `MARKET`, `INDEX_READ`, `STOCKS`, `WATCH`, `PLACES`, `CULTURE`, `GOODS`, `WORK`, `SAJU`, `EN`.
- `icon.png` — 아이폰 홈 화면 아이콘

## 배포 (GitHub Pages)
```bash
cd work/mandol-office
./deploy.sh            # main push + gh-pages 갱신 (Pages 게시 브랜치)
```
권한 때문에 저장소 생성이 거부되면, GitHub에서 빈 공개 저장소 `mandol-office`를 만든 뒤:
```bash
git remote add origin https://github.com/tahareh-maker/mandol-office.git
git push -u origin main
git push origin main:gh-pages
```
**게시 소스는 `gh-pages` 브랜치 / (root).** Pickle의 GitHub App에는 Pages 관리 권한이 없어
API로 Pages를 켜거나 소스를 바꿀 수 없다(403 Resource not accessible by integration).
`gh-pages` 브랜치 push로 Pages가 자동 활성화되었으므로, 내용을 고칠 때는
`main` push 후 반드시 `git push origin main:gh-pages`까지 해야 사이트에 반영된다.
주소: `https://tahareh-maker.github.io/mandol-office/`

## 공개 페이지 주의
이 페이지는 공개 주소입니다. 집 주소·전화번호·생년월일·계좌·정확한 자산/부채 총액·보유 수량/평단·사적 관계 내용·내부 문서 링크는 넣지 않습니다.
사주 원국·생년월일은 사용자 브라우저의 `localStorage`에만 저장됩니다.
