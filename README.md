# TTOKDDI OFFICE (똑띠 비서실)

영주 님의 개인 대시보드. 순수 HTML/CSS/JS 한 파일(v2.7.1)로 동작하며 빌드·외부 CDN 없이 자체 완결됩니다.

## 구성 (v2.7 — 사주 탭 대개편: 세로 원국 · 대운/세운 심층 · 서양 점성술)
- 탭 7개(2027-01-01 순서): ① 오늘 ② 주식 ③ 문화 ④ 영어 노트 ⑤ 사주 ⑥ 부동산 ⑦ 보관함 — 각 탭 `.tnum` 번호 01~07도 같은 순서
  - 서브토글(탭바 바로 아래, 해당 탭에서만, 좁은 화면은 `.seg` 가로 스크롤): 주식 → [오늘 액션 | 보유 종목 | 차트 | 스크리닝 | 지수] · 문화 → [전체 | 근처 | 아티스트 | 축제 | 전시 | 클래식·재즈 | 연극·뮤지컬] · 영어 노트 → [전체 노트 | 자주 틀리는 패턴] · 보관함 → [장소 | 물건] · 사주 → [공부 노트 | 사주 보기] · 부동산 → [분양 레이더 | 청약 체크 | 시세 · DSR]
- ① 오늘: 날씨·날짜·오늘 일정·다음 일정 + `WORK_KEY` 핵심 업무 + `BRIEF` 모닝 브리프(개조식 한 줄 불릿, 시세 항목 없음) + `DECISIONS` 결정 대기 + 2026 성과 갈무리(`MANDOL:FIXED-RES review`, 옛 업무 탭에서 이동). `WORK` 전체는 '업무 진행 현황 전체 보기' 접힘 안. 시세·지수는 오늘 탭에서 빼고 주식 탭에 모음(`TODAY`에 chip[0]==="시장" 항목이 와도 렌더에서 제외).
- ② 주식: 서브탭 5개 — '오늘 액션'(`ACTIONS` act/why/now + `ruleCard` + '파는 시점' `STOCKS[].sell`) · '보유 종목'(`#stockFilters` + `#stockGrid` 평단 대비 %·20일 σ·RSI·20일선 이격률·행동 판단 + 스냅샷 각주) · **'차트'**(`#inv-chart`, v2.5 5·20·60선 전용 차트: `MA_DATA` 19개 지수·종목·BTC 일봉 6개월 `[date,o,h,l,c]`, MA5/20/60은 `maSeries()`로 계산해 SVG `<path data-ma="5|20|60">` `stroke-width="1|2|3"` 세 개만 그림, 종가 캔들·가로 가이드 4줄, 필터 전체|지수|국내주|미국주|코인, 기간 3개월|6개월, 터치·호버 툴팁, 배열 배지 정배열·역배열·혼조·20일선 이탈) · '스크리닝'(`WATCH` + 2027 관심 섹터 + 운용 원칙) · '지수'(`MARKET` + `INDEX_READ` 의미·액션·해설 + 함께 보는 지표 + 거시 흐름×섹터 레이더). 서브뷰는 `.subview[data-sub="invest"][data-val]`(action/hold/chart/screen/index). 아침 일봉 갱신은 `work/mandol-office-tools/update_ma_chart.py`(MA_DATA 블록만 교체).
- ③ 문화: 서브탭 7개(`#segCulture`: all/home/artists/festival/art/classic/musical) — `CULTURE.groups` id와 1:1 매핑해 `renderCulture()`가 해당 그룹만 렌더. `all`·`home`에는 저장한 공연·전시 5곳(`#culturePlacesWrap`, `PLACES`의 cats:"culture")도 함께 표시. `CULTURE`는 금요 12:00 브리핑 액션이 관리.
- ④ 보관함: [장소 | 물건]. 장소는 `PLACES`(cats food/wine/stay; `addr`=내비 붙여넣기용 주소, 카드마다 '주소 복사' 버튼; 선택 필드 `must:true`=카드에 '꼭 가보자 ⭐' 금색 배지, `copy`=주소 복사 버튼에 넣을 짧은 도로명 주소, `kakao`=카카오 지도 링크 버튼) + 종류·지역 칩 + 초성·다중 키워드 검색·`<mark>` 하이라이트. 물건은 `GOODS`(와인 · 시향해 볼 향수 · 식재료) — 검색 지원. 와인은 2027-01-01 통합: `GOODS[0]` `id:"wine"` 한 섹션 안에 `parts`(상시 구매 7항목 → 카테고리별 추천 10항목), 칩은 `전체 | 와인 | 향수 · 시향 | 식재료` 4개. 공연·전시(cats:"culture")는 문화 탭으로 이동.
- ⑤ 영어 노트: 서브탭 2개(`#segEnglish`: notes/patterns). '전체 노트'는 오늘 복습 → 필터·검색 → 날짜별 노트(`EN` 배열, 유형 필터·검색·복습 체크 `mandol.office.english.v1`·듣기) → 복습 방법 → 맨 아래 `Alt Tab Read` 고정 카드(`MANDOL:FIXED-RES alttabread`) → `<details class="recs-fold">` 안에 접힌 추천 원서 4권(`MANDOL:FIXED-RES alttabread-recs`, 기본 닫힘). '자주 틀리는 패턴'은 `EN_PATTERNS` 6묶음(실제 `EN` 문장의 오답→교정문 쌍, `#engPatterns`). 헤더 서재 버튼(`MANDOL:FIXED-RES alttabread-button`) 유지.
- ⑥ 사주: [공부 노트 | 사주 보기]. **사주 보기 내부 서브탭 4개(v2.7)**: `원국 | 대운·세운 | 점성술 | 궁합`. **원국**은 4기둥을 세로(천간 위·지지 아래, 오행 색 배지 · 한글 간지 기본)로 배치하고, 9개 능력치 스탯 + **심층 해석 10카드**(일간·월령·계절 기질 / 통근·강약 / 격국 / 오행·조후·용신 / 십성 분포 / 합충형파해원진 / 연애·배우자궁 / 재물·커리어 / 현실 전략 3줄 / 신살·공망). **대운·세운**은 대운 8개(현재 구간 강조)·세운 2025~2032(2026·2027 강조) 타임라인을 눌러 십성·오행·조후·합충·실전 발현·‘챙길 것/함정’ 심층 해석을 봅니다. **점성술**은 서양 점성술 순수 클라이언트 계산(태양 Meeus 저정밀 · 달 Meeus 47장 · 행성 JPL 근사 궤도요소 + 광행시차·세차 보정, 상승궁·MC, Whole Sign 하우스, 각도 orb, 2026~2029 목성·토성 트랜짓, 4카드 심층 해석)으로 외부 API 없이 오프라인 동작합니다(행성 황경 실측 대비 0.1° 안팎, 상승궁은 출생 시각 민감 — 정확도 안내 표기). **궁합**은 기존 사주 궁합(48~92% 스탯과 별개로 40~90% clamp 유지)에 점성술 시나스트리(핵심 합·트라인·사각·충)를 함께 표시. 입력 폼에 출생지(서울·부산·대구·인천·광주·대전·제주·직접 입력)·시각(HH:MM 선택, 비우면 시진 중앙값) 추가 — 모두 기기 localStorage에만 저장합니다. 공부 노트는 `SAJU` 배열(7단계 로드맵·카드·필터·검색·`mandol.office.sajuChecks`). 사주 보기는 브라우저에서 만세력 계산(한국천문연구원 KASI 24절기·음양력 — `work/saju-match-src`의 data.js/engine.js를 인라인): 내 사주(`mandol.office.sajuMe`)·추가한 사람(`mandol.office.sajuPeople`)을 **localStorage에만** 저장, 원국(세로)·십성·오행·지장간·12운성·납음·관계·대운·세운·서양 점성술·시나스트리, 요약 텍스트 복사 버튼, `#sjDateText` 생년월일 텍스트 입력(양력·음력 공용, `19800926`·`1980-09-26`·`1980.09.26`·`1980/09/26`·공백 자동 파싱, 음력은 윤달 체크)·시간 모름·성별(대운 순행·역행) 입력 지원. 저장된 사람 전환 줄(`나` / 사람들 / `＋ 사람 추가`)은 처음 열 때도 항상 표시. 공개 HTML에는 개인 생년월일·원국을 넣지 않습니다.
- ⑦ 부동산(v2.6): 서브탭 3개(`#segRealty`: radar/check/dsr). **분양 레이더** — 2027 예정 분양 13곳을 카드(`#rtCards .rt-card[data-region|data-band|data-sort|data-ord]`, `별양동 써밋그란디스`·`디에이치 과천르블리스`(대표 카드: 평형별 650세대·자금 납부표)·`관양동 현대아파트 재건축`·`힐스테이트 평촌 센트럴`·서울 9곳·`용산 아세아아파트`)으로 정리, 지역 필터(전체|과천|안양·평촌|동작·관악|서초·강남·송파|용산·영등포) · 예산 필터(전체|10억 이하|10~20억|20억+|분양가 미공개) · 정렬(임박순|예상가순) 칩, 관심 단지 메모(`mandol.office.realtyNotes`, 기기 localStorage 전용). **청약 체크** — 1주택자 민영 1순위 추첨제·불가·처분 의무(제도 기준) · 지역별 예치금 표 · 준비 체크리스트 8항목(`mandol.office.realtyChecks`). **시세 · DSR** — 공개 지역 참고 시세 2카드 + DSR 40% 계산기(`mandol.office.realtyDsr`, 기본 예시값) + 공부 노트 3카드(등기부등본·근저당 / 1주택 비과세·일시적 2주택·취득세 / 모집공고문·DSR). 공개 정보만 담고 개인 주소·자산·대출 금액은 넣지 않습니다.
- 결정 대기 체크(`mandol.office.decisions.v1`)·테마(`mandol.office.theme`, 기본 라이트)는 이 브라우저에만 저장됩니다.
  색은 `:root`(라이트)와 `[data-theme="dark"]` 두 블록의 CSS 변수만 고치면 전체에 반영됩니다.
- 데이터 배열: `TODAY`, `UPCOMING`, `BRIEF`, `DECISIONS`, `WORK_KEY`, `ACTIONS`, `MARKET`, `INDEX_READ`, `STOCKS`, `WATCH`, `MA_DATA`, `PLACES`, `CULTURE`, `GOODS`, `WORK`, `SAJU`, `EN`, `EN_PATTERNS`.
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
