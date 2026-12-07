# TTOKDDI OFFICE (똑띠 비서실)

영주 님의 개인 대시보드. 순수 HTML/CSS/JS 한 파일로 동작하며 빌드가 필요 없습니다.

## 구성
- 6탭: 빛나는 오늘 · 투자 · 보관함 · 업무 · 영어 노트 · 사주 노트. 첫 탭 라벨은 600px 미만에서 `오늘`로 줄어든다.
- 헤더 우측 `서재` 버튼 — `Alt Tab Read`(https://alttabread.com/)를 새 탭으로 연다(480px 이하는 날짜 칩 대신 이 버튼이 남는다).
- 영어 노트 탭: `Alt Tab Read` 고정 리소스 카드 + **추천 원서 4권 카드**(각 책 제목·작가·연도·난이도·한줄 이유·직링크). 두 카드 모두 `MANDOL:FIXED-RES` 주석으로 표시되어 아침 자동 업데이트에서도 유지된다.
- `icon.png` — 아이폰 홈 화면 아이콘
- 데이터는 `index.html` 안의 `TODAY`, `UPCOMING`, `BRIEF`, `DECISIONS`, `ACTIONS`, `MARKET`, `STOCKS`, `WATCH`, `PLACES`, `WORK`, `SAJU`, `EN` 배열에서 수정합니다.
- 투자 탭: `ACTIONS`(맨 위 신호등 3개) · `MARKET`(시장 타일, `chg`는 전일 대비 %) · `STOCKS`(보유 종목, `pl`=손익 상태 라벨) · `WATCH`(추매·신규 고민, 현재가 vs `tgt` 목표 타점).
  `pl.label`은 ‘수익권 / 본전 부근 / 손실 -OO% / 큰 손실 -OO% / 수면 모드’처럼 상태와 대략적 %만 쓰고, 평단 금액·보유 수량은 절대 넣지 않습니다.
- 결정 대기 체크 상태는 브라우저 `localStorage`(`mandol.office.decisions.v1`)에만 저장됩니다.
- 사주 노트: `SAJU` 배열(그룹 `basic` / `sipsung` / `un`, 7단계 로드맵 + 단계별 카드). 카드 익힘 체크는 `localStorage`(`mandol.office.sajuChecks`)에만 저장됩니다. 공개 페이지이므로 개인 원국·생년월일시는 넣지 않고 고전 원전 기준의 공부 노트만 둔다.
- 테마: 기본은 라이트 모드. 헤더 우측 토글(다크/라이트)로 전환하고 선택은 `localStorage`(`mandol.office.theme`)에 저장됩니다. 미설정 시 라이트.
  색은 `:root`(라이트)와 `[data-theme="dark"]` 두 블록의 CSS 변수만 고치면 전체에 반영됩니다.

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
