# AppUi_AutoTest — 경조사 장부 Android 앱 UI 자동화 테스트

> **AI(Claude)와 함께** Android 앱 [경조사 장부](https://github.com/SongHeeKang/gyeongjosa-book)를 만들고,
> 그 앱의 **UI 자동화 테스트 · 테스트케이스 관리 · CI(Jenkins)** 까지 구축한 과정과 결과를 정리한 저장소입니다.

| | |
|---|---|
| **대상 앱** | 경조사 장부 (Flutter · Android) — 결혼식 · 장례식 · 돌잔치에서 주고받은 돈을 사람별로 기록 · [앱 저장소](https://github.com/SongHeeKang/gyeongjosa-book) |
| **테스트 규모** | 테스트케이스 **153개** (자동화 **127개** · 수동 26개) · 요구사항 16개 영역 |
| **마지막 CI 결과** | Jenkins 빌드 #8 · 2026-12-18 14:42 · **성공 125 · 실패 2** (전체 127개 시나리오, 28분 15초) |
| **기술** | Python · Appium 2 (UiAutomator2) · Selenium · behave(BDD) · Allure Report · Jenkins(Docker) · Android Emulator |
| **결과물** | [🎬 CI 실행 영상](https://songheekang.github.io/AppUi_AutoTest/) · [📊 Allure 리포트](https://songheekang.github.io/AppUi_AutoTest/allure-report/) · [📋 테스트케이스](docs/TESTCASES.md) · [📗 엑셀](testcases/경조사장부_테스트케이스.xlsx) · [🤖 Claude로 테스트케이스 만든 과정](docs/TESTCASE_WITH_CLAUDE.md) |

---

## 🎬 CI 실행 영상

Jenkins에서 **[파라미터와 함께 빌드]를 눌러 전체 시나리오를 실행**한 실제 화면입니다.
왼쪽은 Jenkins 파이프라인의 실시간 로그, 오른쪽은 그 순간 테스트 중인 에뮬레이터 화면이며, 마지막에 빌드 결과와 Allure 리포트가 이어집니다.
(실제 28분 15초 실행을 약 33배속으로 줄였습니다.)

[![CI 실행 영상](docs/video/ci-run.gif)](https://songheekang.github.io/AppUi_AutoTest/)

▶ **[원본 화질 영상(mp4)으로 보기](https://songheekang.github.io/AppUi_AutoTest/)** · [mp4 파일](docs/video/ci-run.mp4)

---

## 📊 테스트 결과 (Allure Report)

**[👉 Allure 리포트 열기](https://songheekang.github.io/AppUi_AutoTest/allure-report/)** — 시나리오별 단계 · 실패 화면 스크린샷 · 소요 시간을 볼 수 있습니다.
(저장소에서 바로 받으려면 [docs/allure-report.html](docs/allure-report.html) — 파일 하나로 된 리포트, 내려받아 브라우저로 열기)

| Overview | Behaviors (영역별) |
|---|---|
| ![Allure Overview](docs/images/allure-overview.png) | ![Allure Behaviors](docs/images/allure-behaviors.png) |
| **Graphs** | **Timeline** |
| ![Allure Graphs](docs/images/allure-graphs.png) | ![Allure Timeline](docs/images/allure-timeline.png) |

**실패한 시나리오** — 모두 자동화가 찾아낸 앱 결함입니다([아래](#-자동화로-발견한-앱-결함)).

| TC | 시나리오 | 실패한 단계 |
|---|---|---|
| TC-PPL-003 | 이름 없이 저장하면 이름을 입력하라는 안내가 나온다 | Then "이름을 입력해 주세요." 문구가 바로 보인다 |
| TC-REC-006 | 금액 없이 저장하면 금액을 입력하라는 안내가 나온다 | Then "금액을 입력해 주세요." 문구가 바로 보인다 |

---

## 🧭 진행 과정 — AI(Claude)와 함께

앱과 테스트 코드는 **Claude Code(AI 코딩 에이전트)** 와 대화하며 만들었습니다.
저는 **무엇을 만들고 무엇을 검증할지 정하고, 결과를 직접 확인해 방향을 잡는 역할**을, AI는 **코드 작성 · 실행 · 디버깅 · 문서화**를 맡았습니다.

| 시기 | 단계 | 내용 |
|---|---|---|
| 2026-11-03 ~ 12-10 | **앱 개발** | 기획서를 단계별로 나눠 AI에게 구현을 맡기고, 단계마다 폰에서 확인 → 수정 요청을 반복. 프로젝트 규칙은 [CLAUDE.md](https://github.com/SongHeeKang/gyeongjosa-book/blob/main/CLAUDE.md)에 쌓아 AI가 매번 같은 원칙으로 작업하게 함 (커밋 67개 · Dart 18,845줄) |
| 2026-12-16 | **자동화 설계 · 구현** | 요구사항 → 테스트케이스 엑셀 → behave 시나리오(한국어 Gherkin) → Page Object 구조로 설계. 앱의 위젯에 `TestId`를 달아 안정적인 locator 확보. 결과를 엑셀 '실제 결과'와 Allure 리포트에 자동 반영 |
| 2026-12-17 | **실행 환경 개선** | 자동화 한 번에 맥 용량이 크게 줄어드는 문제 분석(에뮬레이터 디스크 · 메모리 설정) · 명령 하나로 에뮬레이터 · Appium 켜기 → 실행 → 끄기 |
| 2026-12-18 | **CI 구축** | Jenkins를 Docker로 설치(Configuration as Code), 맥을 에이전트로 연결해 에뮬레이터에서 실행 · 중단(Abort) 시 정리 · 실행할 때마다 용량이 쌓이지 않게 에뮬레이터를 읽기 전용으로 · 이 저장소 정리 |

### AI와 일하며 정한 원칙
- **확인은 사람이, 근거는 측정으로.** AI가 "고쳤다"고 하면 실제로 다시 실행해 결과(로그 · 크기 · 화면)로 확인했습니다. 아래 [문제 해결 기록](#-문제-해결-기록)의 숫자는 모두 실제 측정값입니다.
- **규칙은 문서로 남긴다.** 프로젝트 규칙 · 결정 사항을 CLAUDE.md · README에 적어 다음 작업에서도 같은 기준을 쓰게 했습니다.
- **테스트할 수 있게 앱을 만든다.** 자동화를 위해 앱 위젯에 `TestId`(→ Android resource-id)를 달고, debug 빌드에만 '테스트 전용' 메뉴(프로 켜기 · 더미 데이터)를 두었습니다.

---

## 🤖 Claude로 테스트케이스 만들기

테스트케이스 153개는 **Claude Code에게 엑셀 양식을 주고 생성을 맡긴 뒤, 실제 앱에서 실행해 검증**하는 방식으로 만들었습니다.
👉 **자세한 과정: [docs/TESTCASE_WITH_CLAUDE.md](docs/TESTCASE_WITH_CLAUDE.md)** (요청 프롬프트 · 단계별 작업 · 판단 기준 · 기대값을 고친 사례)

![테스트케이스 엑셀](docs/images/testcase-excel.png)

<sub>엑셀 '테스트케이스' 시트(사람 영역 일부). 실제 결과는 자동화가 채운 값 — 🟩 Pass · 🟥 Fail(앱 결함) · 🟨 N/T(수동). 맨 끝 열 '자동화 테스트 가능 여부'는 직접 추가를 요청한 항목입니다.</sub>

| 단계 | 내가 한 일 | Claude가 한 일 |
|---|---|---|
| 요청 | 도구 구성 · 엑셀 열 형식(`요구사항ID · 테스트케이스ID · 품질지표 · 중요도 · 사전조건 · 절차 · 예상 결과 · 실제 결과 · 비고`) · 대시보드 첫 시트 · '자동화 테스트 가능 여부' 열 지정 | — |
| 분석 | — | 앱 소스를 읽어 기능을 **16개 요구사항 영역**으로 나누고, 에뮬레이터에서 Appium으로 실제 화면을 눌러 보며 흐름 확인 |
| 작성 | — | 케이스마다 한국어 시나리오 + `@TC-xxx` 태그 작성 (정상 · 예외 · 경계 · 데이터 유지), 품질지표(ISO/IEC 25010) · 중요도 지정, 자동화 불가 26개는 사유와 함께 분리 |
| 검증 | 결과 · 결함 확인 | 전부 실행해 틀린 기대값은 수정, 앱이 잘못 동작한 2건은 **결함으로 기록** |
| 문서화 | — | 시나리오에서 엑셀을 **자동 생성**(문서와 자동화가 어긋나지 않음), 실행 결과를 '실제 결과'에 자동 반영 |

**테스트케이스 파일**

| 파일 | 내용 |
|---|---|
| [testcases/경조사장부_테스트케이스.xlsx](testcases/경조사장부_테스트케이스.xlsx) | **원본** — 대시보드 · 요구사항 · 테스트케이스(153행) 시트 |
| [docs/TESTCASES.md](docs/TESTCASES.md) | 엑셀을 GitHub에서 보기 좋게 내보낸 것 |
| [features/*.feature](features) | 자동화 테스트케이스 127개 (`@TC-xxx` 태그로 엑셀 행과 연결) |
| [tools/make_testcases.py](tools/make_testcases.py) | 시나리오 + 수동 케이스 → 엑셀 생성 |

---

## 🧪 테스트 설계

```mermaid
flowchart LR
    R[요구사항<br/>16개 영역] --> TC[테스트케이스 엑셀<br/>153개]
    TC --> F[behave 시나리오<br/>*.feature · 한국어]
    F --> S[Step 정의<br/>공통 문장 재사용]
    S --> P[Page Object<br/>화면별 동작]
    P --> A[Appium<br/>UiAutomator2]
    A --> E[Android 에뮬레이터<br/>경조사 장부 앱]
    E --> RES[결과]
    RES --> X[엑셀 '실제 결과' 자동 반영]
    RES --> AL[Allure 리포트]
```

**시나리오 예시** ([features/record.feature](features/record.feature)) — 테스트케이스 ID가 태그로 붙어, 결과가 엑셀의 같은 행에 들어갑니다.

```gherkin
@TC-REC-003
Scenario: 새 사람을 추가하며 보낸 기록을 남기면 사람 탭에 그 사람이 생긴다
  When "김철수"에게 50,000원을 보낸 기록을 남긴다
  And 사람 탭으로 간다
  Then [people_item_김철수]에 "보냄 50,000원"이 보인다
```

- **locator 전략**: 앱의 `TestId('btn_record')` → Android `resource-id`. 화면 글자가 바뀌어도 테스트가 깨지지 않게 했고, 시나리오에서는 `[기록하기 버튼]`처럼 한글 이름으로 씁니다 ([PageElements.py](pages/PageElements.py)).
- **독립성**: 시나리오마다 앱 데이터(DB · 설정 · 파일 · 권한)를 지우고 시작합니다 ([adb.clear_app](utilities/adb.py)). 첫 실행 가이드 · 도움말은 설정값을 미리 심어 건너뜁니다 ([app_state.py](utilities/app_state.py)).
- **재사용 문장**: `[이름]을 누른다` · `[이름]에 "값"을 입력한다` · `"문구" 문구가 보인다` 등 공통 step으로 시나리오 127개를 작성했습니다.
- **수동 케이스**: 알림 도착 · Play 업데이트 · 실제 결제처럼 에뮬레이터로 확인할 수 없는 26개는 '자동화 불가'로 분리해 엑셀에서 관리합니다.

### 테스트케이스 (153개) — [전체 보기](docs/TESTCASES.md)

| 요구사항 | 영역 | 범위 | 시나리오 파일 | TC | 자동화 | Pass | Fail | N/T |
|---|---|---|---|---:|---:|---:|---:|---:|
| [REQ-ONB](docs/TESTCASES.md#req-onb) | 첫 실행 | 첫 실행 가이드(4장) · 건너뛰기 · 이전 백업 불러오기 묻기 | [onboarding.feature](features/onboarding.feature) | 7 | 6 | 6 | 0 | 1 |
| [REQ-HOME](docs/TESTCASES.md#req-home) | 홈 | 요약 카드(기간 선택) · 일정 달력(주간/월) · 다가오는 일정 · 최근 6개월 · 최근 기록 · 섹션 접기 | [home.feature](features/home.feature) | 15 | 15 | 15 | 0 | 0 |
| [REQ-REC](docs/TESTCASES.md#req-rec) | 기록하기 | 연필 버튼 메뉴 · 보낸/받은 돈 기록 입력 · 수정 · 삭제 | [record.feature](features/record.feature) | 10 | 10 | 9 | 1 | 0 |
| [REQ-PPL](docs/TESTCASES.md#req-ppl) | 사람 | 사람 목록 · 검색 · 관계 필터 · 추가 · 수정 · 삭제 · 무료 인원 안내 | [people.feature](features/people.feature) | 12 | 11 | 10 | 1 | 1 |
| [REQ-SCH](docs/TESTCASES.md#req-sch) | 일정 | 남의 행사 일정 추가 · 알림 설정 · 일정 상세 · 수정 · 삭제 · 빠른 연속 입력 | [schedule.feature](features/schedule.feature) | 10 | 10 | 10 | 0 | 0 |
| [REQ-EVT](docs/TESTCASES.md#req-evt) | 행사 | 행사 만들기(내 행사/다른 사람 행사) · 행사 탭 · 내 행사 한도 · 행사 수정 · 삭제 | [event.feature](features/event.feature) | 13 | 13 | 13 | 0 | 0 |
| [REQ-LED](docs/TESTCASES.md#req-led) | 행사 장부 | 행사 장부 작성(손님 · 금액 · 식권 · 계좌) · 되돌리기 · 항목 수정/삭제 · 받기 끝내기 · 내 행사로 바꾸기 | [ledger.feature](features/ledger.feature) | 12 | 12 | 12 | 0 | 0 |
| [REQ-SHR](docs/TESTCASES.md#req-shr) | 공유·다운로드 | 홈 · 행사 상세의 엑셀/텍스트 공유 · 폰에 저장 · 장부 보내기(복사/보내기) | [share.feature](features/share.feature) | 14 | 11 | 11 | 0 | 3 |
| [REQ-STAT](docs/TESTCASES.md#req-stat) | 통계 | 요약 · 월별 그래프 · 관계별/연도별 통계(프로) | [stats.feature](features/stats.feature) | 6 | 6 | 6 | 0 | 0 |
| [REQ-PRO](docs/TESTCASES.md#req-pro) | 프로·결제 | 결제 화면 · 무료 한도(사람 50명 · 내 행사 1개) · 구매/복원 | [pro.feature](features/pro.feature) | 11 | 6 | 6 | 0 | 5 |
| [REQ-SET](docs/TESTCASES.md#req-set) | 설정·백업 | 백업 파일 · 복원 · 자동 백업 · 알림 상태 · 사용 방법 · 문의 · 개인정보처리방침 · 라이선스 · 버전 | [settings.feature](features/settings.feature) | 13 | 11 | 11 | 0 | 2 |
| [REQ-NAV](docs/TESTCASES.md#req-nav) | 화면 이동 | 하단 탭 · 뒤로 가기 · 종료 확인 · 작성 중 나가기 확인 | [navigation.feature](features/navigation.feature) | 8 | 8 | 8 | 0 | 0 |
| [REQ-HELP](docs/TESTCASES.md#req-help) | 도움말 | 화면별 도움말 자동 표시(한 번) · 연필 버튼 > 도움말 · 처음부터 다시 보기 | [help.feature](features/help.feature) | 4 | 4 | 4 | 0 | 0 |
| [REQ-NOTI](docs/TESTCASES.md#req-noti) | 알림 | 일정 알림 예약 · 알림 권한 안내 | (수동) | 4 | 0 | 0 | 0 | 4 |
| [REQ-UPD](docs/TESTCASES.md#req-upd) | 앱 업데이트 | 앱 실행 시 Play 새 버전 확인 · 업데이트 묻기 | (수동) | 4 | 0 | 0 | 0 | 4 |
| [REQ-NFR](docs/TESTCASES.md#req-nfr) | 비기능 | 데이터 유지(신뢰성) · 사용성 · 성능 · 호환성 | [reliability.feature](features/reliability.feature) | 10 | 4 | 4 | 0 | 6 |

엑셀 원본: [testcases/경조사장부_테스트케이스.xlsx](testcases/경조사장부_테스트케이스.xlsx) — 대시보드(진행률 · Pass율 · 자동화율 · 영역별 그래프) · 요구사항 · 테스트케이스 시트

---

## ⚙️ CI/CD 구성 (Jenkins)

```mermaid
flowchart LR
    U[사용자] -->|파라미터와 함께 빌드| J
    subgraph Docker
      J[Jenkins controller<br/>Configuration as Code<br/>Allure plugin]
    end
    J <-->|WebSocket| AG
    subgraph Mac[macOS 에이전트 mac-android]
      AG[agent] --> RUN[allure-behave-run.sh]
      RUN --> EMU[에뮬레이터 켜기<br/>읽기 전용]
      RUN --> APM[Appium 켜기]
      RUN --> BH[behave 실행]
      BH --> OFF[Appium · 에뮬레이터 끄기]
    end
    AG -->|결과| J
    J --> REP[Allure 리포트 · 엑셀 · 로그 보관]
```

- **왜 이렇게 나눴나**: Android 에뮬레이터는 맥의 Docker(리눅스 VM) 안에서 돌릴 수 없어, Jenkins 본체만 Docker로 두고 테스트는 맥 에이전트에서 실행합니다.
- **파이프라인** ([Jenkinsfile](Jenkinsfile)): 준비(가상환경) → 앱 빌드(옵션) → 자동화 → 결과 반영(엑셀) · Allure · 아티팩트 보관
- **파라미터**: `TARGET`(feature 파일/폴더) · `TAGS`(예: `@TC-REC-003`, `not @slow`) · `BUILD_APP`(앱을 새로 빌드해 설치)
- **빌드 상태**: 성공 / 불안정(실패한 시나리오 있음) / 실패(실행 준비 실패) · 중단하면 결과를 엑셀에 넣지 않음
- **설치**: `cd jenkins && ./setup.sh` 한 번 ([jenkins/](jenkins/) — Dockerfile · docker-compose · casc · 에이전트 스크립트)

| Job · 파라미터 | 파이프라인 단계 |
|---|---|
| ![Jenkins 파라미터](docs/images/jenkins-params.png) | ![Jenkins 파이프라인](docs/images/jenkins-pipeline.png) |
| **실시간 로그 (실행 중)** | **빌드 결과** |
| ![Jenkins 실행 중](docs/images/jenkins-running.png) | ![Jenkins 결과](docs/images/jenkins-build.png) |

### 테스트 중인 앱 화면

CI 실행 중 에뮬레이터에서 캡처한 화면입니다 (홈 · 행사 장부 작성 · 내역 추가 · 행사 만들기 · 일정 추가 · 사람 탭).

| ![app-1.png](docs/images/app-1.png) | ![app-2.png](docs/images/app-2.png) | ![app-3.png](docs/images/app-3.png) | ![app-4.png](docs/images/app-4.png) | ![app-5.png](docs/images/app-5.png) | ![app-6.png](docs/images/app-6.png) |
|---|---|---|---|---|---|

---

## 🐞 자동화로 발견한 앱 결함

| TC | 내용 | 상태 |
|---|---|---|
| TC-REC-006 | 내역 추가 창에서 금액 없이 [저장] → '금액을 입력해 주세요.' 안내가 창 뒤에 가려 보이지 않음 (저장은 막힘) | 앱 수정 필요 (`@known_defect`) |
| TC-PPL-003 | 사람 추가 창에서 이름 없이 [저장] → '이름을 입력해 주세요.' 안내가 창 뒤에 가려 보이지 않음 (저장은 막힘) | 앱 수정 필요 (`@known_defect`) |

---

## 🔧 문제 해결 기록

자동화 · CI를 만들며 부딪힌 문제와 원인, 해결 방법입니다. (숫자는 실제 측정값)

| 문제 | 원인 | 해결 |
|---|---|---|
| 자동화를 돌리면 **맥 저장 공간이 120GB 가까이 줄어듦** | 에뮬레이터 데이터 파티션이 128GB · RAM 12GB(맥 16GB)로 잡혀 있었음. 기기 데이터 파일(qcow2)은 기기 안에서 지워도 줄지 않음 | 데이터 파티션 16GB · RAM 4GB로 줄이고 초기화 → 디스크 파일 **17GB → 0.96GB** |
| Jenkins로 돌릴 때마다 **용량이 계속 줄어듦** | 시나리오마다 `pm clear`로 지우고 다시 쓰는 공간을 맥 파일이 돌려주지 않음 (기기 안 사용량 1.7GB인데 파일은 4.1GB, **약 7분 실행에 3GB 증가**) | 에뮬레이터를 **읽기 전용(`-read-only`)** 으로 실행 → 변경은 임시 파일에만 쓰고 끌 때 삭제. 빌드 #8 전체 실행(28분 15초) 전후 디스크 파일 **1.54GB → 1.54GB (바이트 단위로 같음)** |
| 실행 **중에** 쓰는 임시 공간이 큼 (시나리오별 실시간 측정) | `pm clear`가 Flutter 디버그 빌드의 `flutter_assets`(약 105MB)까지 지워, 시나리오마다 앱이 이를 다시 풀어 씀 | `adb.clear_app()`: `flutter_assets`만 남기고 앱 데이터 · 외부 폴더 · 권한을 초기화 (공유 시트가 남지 않게 HOME · 관련 앱 종료 포함). 127개 시나리오 전체 실행 기준 임시 디스크 최대 **1,331MB → 851MB (−36%)**, 끝나면 0MB · 기본 디스크는 바이트 단위로 그대로 · 결과는 125 통과 / 2 알려진 결함으로 같음 |
| Appium 서버 · 자동화를 따로 띄워야 해서 번거로움 | — | `allure-behave-run.sh`가 에뮬레이터 · Appium을 필요할 때 켜고, 끝나거나 Ctrl+C로 멈추면 직접 켠 것만 끔 |
| Jenkins 에이전트에서 **Appium이 안 켜짐** | 에이전트 PATH에서 nvm의 옛 **Appium 1.22.3**이 먼저 잡힘 (터미널은 2.5.4) | PATH 순서 수정 + 실행 로그에 Appium 버전 출력 |
| Jenkins에서 **Abort해도 프로세스가 남음** | macOS에서는 Jenkins가 다른 프로세스의 환경 변수를 읽지 못해 손자 프로세스를 정리하지 못함 | 실행 스크립트가 PID를 남기고, Jenkins가 그 PID에 종료 신호 → behave · Appium · 에뮬레이터 순서로 정리 |
| Jenkins 로그가 끝날 때까지 안 보임 | 파이프로 출력하면 Python이 출력을 모아 둠 | `PYTHONUNBUFFERED=1` → 시나리오가 실시간으로 찍힘 |
| 화면을 넘기면 키보드에 글자가 입력됨 | Gboard 위에서 스와이프 | 실행 중에는 빈 키보드(`io.appium.settings/.EmptyIME`)로 바꾸고 끝나면 되돌림 |
| Flutter 버튼 위치를 옛 자리로 알려 줌 | 위쪽 내용이 바뀌면 접근성 정보 갱신이 늦음 | `BasePage.wait_label()`이 글자를 확인하고 필요하면 살짝 스크롤해 다시 읽음 |

---

## 📁 구조 · 실행 방법

```
├── features/          # behave 시나리오 (*.feature) · steps · environment.py(시나리오마다 초기화 · 실패 스크린샷)
├── pages/             # Page Object (화면별 동작) · PageElements.py (TestId · 한글 이름 표)
├── base/BasePage.py   # 공통 동작: 찾기 · 기다리기 · 스크롤 · 누르기 · 입력 · 확인
├── utilities/         # adb 도구 · 로거 · 앱 설정값 심기
├── tools/             # 테스트케이스 엑셀 만들기 · 결과 반영 · Markdown 내보내기
├── testcases/         # 테스트케이스 엑셀
├── Jenkinsfile        # CI 파이프라인
├── jenkins/           # Jenkins(Docker) · Configuration as Code · 맥 에이전트 스크립트
├── docs/              # 테스트케이스 문서 · 스크린샷 · 영상 · Allure 리포트(단일 파일) · 실행 가이드
└── *.sh               # 실행 스크립트 (에뮬레이터 · Appium · 자동화 · 리포트)
```

```bash
./allure-generate.sh                         # 로컬: 에뮬레이터 · Appium 켜기 → 전체 실행 → 끄기 → 리포트 → 엑셀 반영
./allure-behave-run.sh --tags=@TC-REC-003    # 케이스 하나만
cd jenkins && ./setup.sh                     # Jenkins(Docker) 설치 · 에이전트 연결 → http://localhost:8090
```

설치 · 환경 · 자세한 사용법: **[docs/GUIDE.md](docs/GUIDE.md)**
