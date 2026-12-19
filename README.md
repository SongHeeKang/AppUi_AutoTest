# Gyeongjosa_AI_Project — AI(Claude)와 함께 만든 '경조사 장부' 앱

> **기획 → 앱 개발 → Play 스토어 배포 → 테스트케이스 → UI 자동화 → CI/CD** 까지,
> Android 앱 하나를 **AI(Claude)와 함께 처음부터 끝까지** 진행한 과정과 결과를 정리한 저장소입니다.

| | |
|---|---|
| **앱** | 경조사 장부 (Flutter · Android) — 결혼식 · 장례식 · 돌잔치에서 주고받은 돈을 사람별 · 행사별로 기록 |
| **Google Play** | [경조사 장부 - 축의금 부의금 기록](https://play.google.com/store/apps/details?id=com.appmihk.gyeongjosa) |
| **기간** | 2026-11-03 ~ 2026-12-18 |
| **AI 도구** | Claude 웹(기획서 · 디자인 시안) · VS Code + Claude Code(앱 · 테스트 · 자동화 · CI) |
| **숫자로 보기** | 앱 커밋 67개 · Dart 18,845줄 · 테스트케이스 **153개**(자동화 127 · 수동 26) · 최근 CI 결과 **Pass 125 · Fail 2**(Fail은 자동화로 찾은 앱 결함) |
| **결과물** | [🎬 CI 실행 영상](https://songheekang.github.io/Gyeongjosa_AI_Project/) · [📊 Allure 리포트](https://songheekang.github.io/Gyeongjosa_AI_Project/allure-report/) · [📋 테스트케이스](docs/TESTCASES.md) · [📗 엑셀](testcases/경조사장부_테스트케이스.xlsx) · [🗺️ 화면 흐름도](https://songheekang.github.io/Gyeongjosa_AI_Project/flow/) · [🧭 앱 둘러보기](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/) |

---

## 🧭 진행 순서

```mermaid
flowchart LR
    S1[1 기획<br/>Claude 웹] --> S2[2 앱 개발<br/>VS Code + Claude Code]
    S2 --> S3[3 배포<br/>Google Play]
    S3 --> S4[4 테스트케이스<br/>Claude Code]
    S4 --> S5[5 UI 자동화<br/>Appium · behave · Allure]
    S5 --> S6[6 CI/CD<br/>Docker Jenkins]
```

| 단계 | 기간 | 도구 | 내가 한 일 | Claude가 한 일 | 자세히 |
|---|---|---|---|---|---|
| **1. 기획** | 11-03 ~ 11-26 | Claude 웹 (문서 · 디자인 캔버스) | 아이디어 · 대상 · 수익 모델 결정, 시안 고르기, 폰 테스트 결과로 기획 수정 | 기획서 작성, 홈 시안 5종 · 아이콘 시안 19종, **개발 요청문** 작성 | [📄 1-planning](docs/1-planning.md) |
| **2. 앱 개발** | 11-03 ~ 12-10 | VS Code + Claude Code · Flutter | 요청문을 한 단계씩 전달, 에뮬레이터 · 실제 폰에서 확인하고 고칠 점 요청 | 구현 · `flutter analyze` · 단위 테스트 · 커밋, CLAUDE.md 규칙 유지 | [📄 2-app-development](docs/2-app-development.md) |
| **3. 배포** | 11-26 ~ 12-10 | Claude Code · Play Console | Play Console 등록 · 앱 콘텐츠 · 테스트 트랙 · 인앱 상품 | 서명 키 · AAB 빌드, 스토어 이미지 · 글, 등록 안내서 · 심사 점검표 | [📄 3-release](docs/3-release.md) |
| **4. 테스트케이스** | 12-16 | Claude Code (xlsx) | 엑셀 양식 · '자동화 가능 여부' 열 지정, 결과 검토 | 앱 분석 · 16개 영역 · 153개 케이스, 실제 앱에서 기대값 검증 | [📄 4-testcases](docs/4-testcases.md) |
| **5. UI 자동화** | 12-16 ~ 12-17 | Python · Appium · behave · Allure | 도구 구성 지정, "명령 하나로 실행" 요청, 맥 용량 문제 제보 | Page Object · 시나리오 127개, 실행 스크립트, 결과 엑셀 자동 반영 | [📄 5-automation](docs/5-automation.md) |
| **6. CI/CD** | 12-18 | Docker Jenkins · macOS 에이전트 | Docker로 설치 요청, 빌드 실행 · 확인, 용량 문제 재측정 요청 | Jenkins(CasC) · 에이전트 · Jenkinsfile, Abort 정리 · 디스크 문제 해결 | [📄 6-ci-cd](docs/6-ci-cd.md) |

---

## 📱 앱 한눈에 보기 — 화면 흐름도

실제 앱 화면 34장을 UI 자동화 코드로 자동 촬영해, 화면 사이 이동을 화살표로 이은 지도입니다. (피그마 없이 만들고, 앱이 바뀌면 다시 찍어 새로 만듭니다.)

**[🗺️ 화면 흐름도 열기](https://songheekang.github.io/Gyeongjosa_AI_Project/flow/)** — 드래그로 이동 · 휠로 확대 · 화면을 누르면 크게

[<img src="docs/images/app-flow.png" alt="앱 화면 흐름도" width="420">](https://songheekang.github.io/Gyeongjosa_AI_Project/flow/)

👉 [흐름도 만드는 방법 · UI 부품 카탈로그(Widgetbook)](docs/app-flow.md)

---

## 🧭 앱 둘러보기 — Widgetbook 가이드 투어

실제 앱 화면 위에 **노란 테두리로 지금 볼 곳을 비추고, 옆 카드로 한 단계씩 설명**하는 투어입니다. driver.js 같은 자바스크립트 대신 **Flutter + [Widgetbook](https://www.widgetbook.io/)** 으로 만들었습니다. (README 안에서는 스크립트가 돌지 않아서, 웹으로 빌드해 GitHub Pages에 올리고 여기서 연결합니다.)

**[▶ 앱 둘러보기 열기](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/)** — [다음] · 화면 누르기 · 키보드 ← → 로 넘기기, 오른쪽 패널에서 단계 바로 가기 · 자동 넘기기

[<img src="docs/images/app-tour.gif" alt="앱 둘러보기 — 홈 화면 가이드 투어" width="560">](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A1-%ED%99%88/%ED%99%88-%EB%91%98%EB%9F%AC%EB%B3%B4%EA%B8%B0/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4)

| 장 | 바로 가기 |
|---|---|
| ⓪ 전체 플로우 | [처음부터 끝까지 (64단계)](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%93%AA-%EC%A0%84%EC%B2%B4-%ED%94%8C%EB%A1%9C%EC%9A%B0/%EC%B2%98%EC%9D%8C%EB%B6%80%ED%84%B0-%EB%81%9D%EA%B9%8C%EC%A7%80/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) · [전체 흐름 지도](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%93%AA-%EC%A0%84%EC%B2%B4-%ED%94%8C%EB%A1%9C%EC%9A%B0/%EC%B2%98%EC%9D%8C%EB%B6%80%ED%84%B0-%EB%81%9D%EA%B9%8C%EC%A7%80/%ED%9D%90%EB%A6%84-%EC%A7%80%EB%8F%84) |
| ① 처음 실행 | [첫 실행](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A0-%EC%B2%98%EC%9D%8C-%EC%8B%A4%ED%96%89/%EC%B2%AB-%EC%8B%A4%ED%96%89-%ED%9D%90%EB%A6%84/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) |
| ② 홈 | [홈](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A1-%ED%99%88/%ED%99%88-%EB%91%98%EB%9F%AC%EB%B3%B4%EA%B8%B0/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) |
| ③ 기록하기 | [보냈어요](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A2-%EA%B8%B0%EB%A1%9D%ED%95%98%EA%B8%B0/%EB%B3%B4%EB%83%88%EC%96%B4%EC%9A%94/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) · [일정 추가](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A2-%EA%B8%B0%EB%A1%9D%ED%95%98%EA%B8%B0/%EC%9D%BC%EC%A0%95-%EC%B6%94%EA%B0%80/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) · [행사 장부 작성](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A2-%EA%B8%B0%EB%A1%9D%ED%95%98%EA%B8%B0/%ED%96%89%EC%82%AC-%EC%9E%A5%EB%B6%80-%EC%9E%91%EC%84%B1/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) |
| ④ 사람 · 행사 | [사람 탭](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A3-%EC%82%AC%EB%9E%8C-%C2%B7-%ED%96%89%EC%82%AC/%EC%82%AC%EB%9E%8C-%ED%83%AD/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) · [행사 탭](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A3-%EC%82%AC%EB%9E%8C-%C2%B7-%ED%96%89%EC%82%AC/%ED%96%89%EC%82%AC-%ED%83%AD/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) |
| ⑤ 통계 · 설정 | [통계와 프로](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A4-%ED%86%B5%EA%B3%84-%C2%B7-%EC%84%A4%EC%A0%95/%ED%86%B5%EA%B3%84%EC%99%80-%ED%94%84%EB%A1%9C/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) · [설정 · 백업](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A4-%ED%86%B5%EA%B3%84-%C2%B7-%EC%84%A4%EC%A0%95/%EC%84%A4%EC%A0%95-%C2%B7-%EB%B0%B1%EC%97%85/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4) |

👉 [투어 만드는 방법 · 단계 추가하기](app_tour/README.md)

---

## 1. 기획 — Claude 웹에서 기획서와 시안

Claude 웹의 문서와 디자인 캔버스로 기획서와 화면 시안을 함께 만들었습니다. 시안을 나란히 미리 보며 고르고, 기획서 안에 **VS Code의 Claude Code에 그대로 붙여 넣을 단계별 개발 요청문**까지 써 두었습니다.

![홈 화면 디자인 시안 5종](docs/images/plan-mockups.png)

👉 [기획서 요약 · 최종 시안 · 주요 결정과 이유](docs/1-planning.md)

## 2. 앱 개발 — VS Code + Claude Code로 Flutter 구현

기획서의 요청문을 한 단계씩 Claude Code에 전달하고(기본 11단계 + 추가 요청 34개), 단계마다 에뮬레이터와 실제 폰에서 확인했습니다. 프로젝트 규칙은 `CLAUDE.md`에 쌓아 AI가 매번 같은 원칙으로 작업하게 했습니다.

| ![홈](docs/images/store/01_home.png) | ![행사 장부 작성](docs/images/store/02_ledger.png) | ![사람 상세](docs/images/store/03_person.png) | ![일정 알림](docs/images/store/04_schedule.png) | ![공유하기](docs/images/store/05_share.png) | ![통계](docs/images/store/06_stats.png) |
|---|---|---|---|---|---|

👉 [개발 방식 · CLAUDE.md · 진행 기록 · 기술 구성](docs/2-app-development.md)

## 3. 배포 — Google Play 출시

Claude Code가 출시용 빌드 · 서명 · 스토어 이미지 · 등록 안내서를 만들고, 저는 Play Console에서 등록 · 테스트 트랙 · 인앱 상품을 진행했습니다.

![스토어 그래픽 이미지](docs/images/store/feature_graphic.png)

👉 [역할 나누기 · 출시 과정 · 심사 대비 점검](docs/3-release.md)

## 4. 테스트케이스 — Claude로 153개 생성

엑셀 양식만 정해 주고 Claude Code에게 생성을 맡긴 뒤, **실제 앱에서 실행해 기대값을 검증**했습니다. 시나리오(`@TC-xxx`)에서 엑셀을 자동으로 만들어 문서와 자동화가 어긋나지 않습니다.

![테스트케이스 엑셀](docs/images/testcase-excel.png)

| 테스트케이스 파일 | 내용 |
|---|---|
| [testcases/경조사장부_테스트케이스.xlsx](testcases/경조사장부_테스트케이스.xlsx) | **원본** — 대시보드 · 요구사항 · 테스트케이스(153행) 시트 |
| [docs/TESTCASES.md](docs/TESTCASES.md) | 엑셀을 GitHub에서 보기 좋게 내보낸 것 |
| [features/*.feature](features) | 자동화 테스트케이스 127개 (`@TC-xxx` 태그로 엑셀 행과 연결) |

👉 [요청 프롬프트 · 생성 순서 · 자동화 가능 여부 판단 기준 · 기대값을 고친 사례](docs/4-testcases.md)

## 5. UI 자동화 — Appium · behave · Allure

테스트케이스를 한국어 BDD 시나리오로 자동화하고, 명령 하나로 에뮬레이터 · Appium 실행 → 전체 테스트 → 종료 → 리포트 · 엑셀 반영까지 이어지게 했습니다.

| Allure Overview | Behaviors (영역별) |
|---|---|
| ![Allure Overview](docs/images/allure-overview.png) | ![Allure Behaviors](docs/images/allure-behaviors.png) |

**[📊 Allure 리포트 열기](https://songheekang.github.io/Gyeongjosa_AI_Project/allure-report/)** · 실패 2건은 자동화로 찾은 앱 결함입니다(입력 안내 문구가 입력 창에 가려 보이지 않음).

👉 [테스트 설계 · 결과 · 발견한 결함 · 문제 해결 기록 · 실행 방법](docs/5-automation.md)

## 6. CI/CD — Docker Jenkins

Jenkins 본체는 Docker로, 테스트는 에뮬레이터를 돌릴 수 있는 맥 에이전트에서 실행합니다. 아래는 Jenkins에서 전체 시나리오를 실행한 실제 화면(28분 15초를 약 33배속)입니다.

[![CI 실행 영상](docs/video/ci-run.gif)](https://songheekang.github.io/Gyeongjosa_AI_Project/)

▶ **[원본 화질 영상으로 보기](https://songheekang.github.io/Gyeongjosa_AI_Project/)**

👉 [구성 · 파이프라인 · 문제 해결 기록](docs/6-ci-cd.md)

---

## 🤝 AI와 일하며 정한 원칙

- **결정은 사람이, 실행은 AI가.** 무엇을 만들고 무엇을 검증할지는 제가 정하고, AI는 작성 · 실행 · 디버깅 · 문서화를 맡았습니다.
- **확인은 직접, 근거는 측정으로.** AI가 "고쳤다"고 하면 실제로 다시 실행해 로그 · 화면 · 디스크 크기로 확인했습니다. 문서의 숫자는 모두 실제 측정값입니다.
- **규칙은 문서로 남긴다.** 기획서 · `CLAUDE.md` · README에 결정과 이유를 남겨, 대화가 바뀌어도 같은 기준으로 일하게 했습니다.
- **한 번에 한 단계씩.** 요청을 작게 나눠 문제가 생긴 위치를 바로 알 수 있게 했습니다.
- **테스트할 수 있게 만든다.** 개발 단계부터 위젯에 `TestId`를 달고, debug 빌드에만 테스트 전용 메뉴를 두어 자동화가 쉬운 앱으로 만들었습니다.

---

## 📁 저장소 구성

앱 소스 저장소는 비공개이며, 이 저장소에는 **각 단계의 기록과 결과물**, 그리고 **UI 자동화 · CI 코드 전체**가 있습니다.

```
├── docs/
│   ├── 1-planning.md ~ 6-ci-cd.md   # 단계별 진행 기록
│   ├── TESTCASES.md                 # 테스트케이스 153개 (엑셀에서 내보냄)
│   ├── GUIDE.md                     # 자동화 설치 · 실행 가이드
│   ├── app-flow.md · flow/          # 화면 흐름도 (설명 · 페이지 · 화면 34장)
│   ├── images/ · video/             # 시안 · 앱 화면 · 스토어 이미지 · Allure · Jenkins 화면 · CI 영상
│   └── allure-report.html           # Allure 리포트 (파일 하나)
├── app_tour/          # 앱 둘러보기 (Flutter · Widgetbook 가이드 투어, Pages 의 /tour/)
├── testcases/         # 테스트케이스 엑셀 (원본)
├── features/          # behave 시나리오 (*.feature, 한국어) · steps · environment.py
├── pages/ · base/     # Page Object · 공통 동작
├── utilities/ · tools/ # adb 도구 · 엑셀 생성 / 결과 반영 / Markdown 내보내기
├── Jenkinsfile · jenkins/  # CI 파이프라인 · Jenkins(Docker, Configuration as Code) · 맥 에이전트
└── *.sh               # 실행 스크립트 (에뮬레이터 · Appium · 자동화 · 리포트)
```

```bash
./allure-generate.sh                         # 에뮬레이터 · Appium 켜기 → 전체 실행 → 끄기 → 리포트 → 엑셀 반영
./allure-behave-run.sh --tags=@TC-REC-003    # 케이스 하나만
cd jenkins && ./setup.sh                     # Jenkins(Docker) 설치 · 에이전트 연결 → http://localhost:8090
```
