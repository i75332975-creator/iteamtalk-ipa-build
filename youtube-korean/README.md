# 유튜브 (한국어) — iDroid용 iOS 앱

`m.youtube.com` 을 WKWebView 로 감싼 아주 가벼운 SwiftUI 앱입니다.

- 화면 아래에 **뒤로 · 앞으로 · 홈 · 새로고침** 버튼이 있고, 모두 한국어 VoiceOver 레이블이 붙어 있습니다.
- 한국어 UI(`ko.lproj`), 최소 iOS 15.0, arm64, 무서명(ad-hoc 서명) `.ipa`.
- 광고 차단이나 로그인 우회 기능은 없습니다. 정식 모바일 유튜브 화면을 그대로 씁니다.

## 빌드

GitHub Actions `macos-15` 러너에서 `youtube-korean/ci/build.sh` 가 빌드하고, 결과물
`YouTubeKorean.ipa` 를 릴리스 자산으로 올립니다.
트리거는 `.github/workflows/youtube-korean.yml` (push) 입니다.

로컬 소스만으로 빌드하려면 이 폴더에서:

```
xcodegen generate
xcodebuild -project YouTubeKorean.xcodeproj -scheme YouTubeKorean \
  -configuration Release -sdk iphoneos -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO build
```
