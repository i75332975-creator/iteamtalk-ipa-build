#!/usr/bin/env bash
# 한국어 유튜브 iOS 앱(.ipa) 무서명 빌드 스크립트
# GitHub Actions macos-15 러너에서 실행한다.
set -euo pipefail

echo "== Xcode =="
xcodebuild -version || true

echo "== XcodeGen =="
if ! command -v xcodegen >/dev/null 2>&1; then
  brew install xcodegen
fi
xcodegen generate

echo "== Build (iphoneos / arm64, unsigned) =="
xcodebuild \
  -project YouTubeKorean.xcodeproj \
  -scheme YouTubeKorean \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  DEVELOPMENT_TEAM="" \
  build

APP_PATH="$(find build/Build/Products -maxdepth 2 -name 'YouTubeKorean.app' -type d | head -n 1)"
if [ -z "${APP_PATH}" ]; then
  echo "!! 앱 번들을 찾지 못했습니다"
  find build -maxdepth 5 -name "*.app" -type d || true
  exit 1
fi
echo "APP_PATH=${APP_PATH}"

rm -rf Payload YouTubeKorean.ipa
mkdir -p Payload
cp -R "${APP_PATH}" Payload/YouTubeKorean.app

# 한국어/영어 InfoPlist.strings 를 항상 번들 안에 넣는다
for L in ko en; do
  mkdir -p "Payload/YouTubeKorean.app/${L}.lproj"
  cp "L10n/${L}/InfoPlist.strings" "Payload/YouTubeKorean.app/${L}.lproj/InfoPlist.strings"
done

echo "== Bundle =="
plutil -p Payload/YouTubeKorean.app/Info.plist
ls Payload/YouTubeKorean.app
lipo -info Payload/YouTubeKorean.app/YouTubeKorean || true

echo "== Ad-hoc sign =="
codesign --force --sign - --timestamp=none Payload/YouTubeKorean.app
codesign -dvv Payload/YouTubeKorean.app 2>&1 | head -n 12 || true

zip -qry YouTubeKorean.ipa Payload
ls -lh YouTubeKorean.ipa

echo "== IPA contents =="
unzip -l YouTubeKorean.ipa | head -n 40

echo "== Upload as release asset =="
TAG="build-$(date -u +%Y%m%d-%H%M%S)"
gh release create "${TAG}" YouTubeKorean.ipa \
  --title "YouTubeKorean .ipa (${TAG})" \
  --notes "한국어 유튜브 앱 무서명 .ipa (VoiceOver 지원). 커밋 ${GITHUB_SHA:-unknown}"
echo "RELEASE_TAG=${TAG}"
