#!/usr/bin/env bash
# 앱 둘러보기(Widgetbook) 웹 빌드.
#   ./build.sh            → build/web 에 빌드 (GitHub Pages /tour/ 경로 기준)
#   ./build.sh --local    → 로컬 확인용 (base href "/")
# 화면은 화면 흐름도와 같은 docs/flow/screens 를 그대로 씁니다.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf assets/screens
mkdir -p assets/screens
cp ../docs/flow/screens/*.png assets/screens/

flutter pub get
if [[ "${1:-}" == "--local" ]]; then
  # 인터넷 없이도 열리도록 CanvasKit 을 함께 넣습니다.
  flutter build web --release --base-href / --no-web-resources-cdn
else
  flutter build web --release --base-href /Gyeongjosa_AI_Project/tour/ --web-content-hash
fi
