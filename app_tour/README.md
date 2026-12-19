# 🧭 앱 둘러보기 (Widgetbook 가이드 투어)

[← 전체 과정](../README.md) · **[▶ 열기](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/)**

실제 앱 화면 위에서 **지금 볼 곳을 노란 테두리로 비추고, 옆 카드로 한 단계씩 설명**하는 투어입니다.
driver.js 같은 웹 투어 도구 대신 Flutter와 [Widgetbook](https://www.widgetbook.io/)으로 만들었습니다.

![앱 둘러보기](../docs/images/app-tour.gif)

## 구성

| Widgetbook | 이 투어에서 |
|---|---|
| 폴더 | 장 (⓪ 전체 플로우, ① 처음 실행 ~ ⑤ 통계 · 설정) |
| 컴포넌트 | 투어 하나 (홈 둘러보기, 보냈어요 …) — 9개 · 64단계 |
| 유스케이스 | **가이드 투어**(한 단계씩) · **한눈에 보기**(모든 단계를 한 장에) |
| 노브(오른쪽 패널) | 단계 바로 가기 · 강조 표시 켜고 끄기 · 자동 넘기기(3초) |
| ⓪ 전체 플로우 | **처음부터 끝까지**(모든 투어를 이어 64단계) · **흐름 지도**(장마다 화면을 화살표로 이은 한 장, 누르면 그 투어로) |
| 첫 화면 | 앱 소개 + 전체 플로우 · 투어 카드 (누르면 바로 시작) |

- 화면은 [화면 흐름도](../docs/app-flow.md)와 같은 **실제 앱 스크린샷**(`docs/flow/screens/`)을 그대로 씁니다. `tools/capture_flow.py`로 화면을 다시 찍으면 투어도 같이 새 화면으로 바뀝니다.
- 앱 소스는 비공개라, 앱 코드를 불러오지 않고 스크린샷 위에 강조 영역을 그립니다. 앱 코드가 공개되지 않으니 웹에 올려도 안전합니다.
- 한글이 처음에 네모로 보이지 않도록 Noto Sans KR 부분 글꼴을 함께 넣었습니다 ([fonts/](fonts/README.md)).

## 단계 추가 · 수정

[lib/tour_data.dart](lib/tour_data.dart)에 한 줄씩 적습니다.

```dart
TourStep('10_home', '연필 버튼',                       // 화면 파일 이름, 제목
    '모든 기록은 여기서 시작해요.',                        // 설명
    spot: _r(0.785, 0.79, 0.16, 0.075),                // 강조 영역: x, y, 너비, 높이 (화면 대비 비율 0~1)
    tip: '어느 탭에서든 같은 자리에 있어요.'),              // 노란 상자 팁 (선택)
```

비율 좌표라 스크린샷 해상도가 바뀌어도 위치가 맞습니다. `spot`을 빼면 강조 없이 화면 전체를 보여 줍니다.

## 실행 · 배포

```bash
cd app_tour
./build.sh --local && (cd build/web && python3 -m http.server 8080)   # http://localhost:8080
flutter run -d chrome                                                  # 개발 중 (먼저 ./build.sh --local 한 번)
```

`main`에 `app_tour/` 나 `docs/flow/screens/` 변경이 올라가면 [GitHub Actions](../.github/workflows/app-tour.yml)가 웹으로 빌드해
`gh-pages` 브랜치의 `tour/` 폴더에 올립니다. 다른 Pages 파일(CI 영상 · Allure 리포트 · 흐름도)은 그대로 둡니다.

특정 투어로 바로 가는 주소는 `…/tour/#/?path=<장>/<투어>/가이드-투어` 형식입니다 (공백은 `-`). 예: [홈 둘러보기](https://songheekang.github.io/Gyeongjosa_AI_Project/tour/#/?path=%E2%91%A1-%ED%99%88/%ED%99%88-%EB%91%98%EB%9F%AC%EB%B3%B4%EA%B8%B0/%EA%B0%80%EC%9D%B4%EB%93%9C-%ED%88%AC%EC%96%B4). 주소 끝에 `&preview`를 붙이면 양옆 패널 없이 투어만 보입니다.
