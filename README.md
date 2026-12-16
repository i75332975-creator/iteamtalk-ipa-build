# iTeamTalk unsigned .ipa

BearWare's open-source iOS client `iTeamTalk` (`BearWare/TeamTalk5`, `Client/iTeamTalk`)
built as an **unsigned** `.ipa` on GitHub's macOS runners, so it can be sideloaded into
an iOS runner such as iDroid for text chat.

## What the workflow does

`.github/workflows/build-ipa.yml` (run it from the **Actions** tab → *Build unsigned iTeamTalk .ipa* → *Run workflow*):

1. downloads the TeamTalk 5 iOS SDK Standard Edition v5.23a
   (`https://www.bearware.dk/teamtalksdk/v5.23a/tt5sdk_v5.23a_ios_universal.7z`),
   which ships the full `Client/iTeamTalk` sources plus the prebuilt
   `Library/TeamTalk_DLL/libTeamTalk5.a` (universal x86_64 + arm64) and `TeamTalk.h`;
2. installs a shared scheme (`ci/iTeamTalk.xcscheme`) so `xcodebuild -scheme iTeamTalk` works headless;
3. builds with `xcodebuild -sdk iphoneos ARCHS=arm64 CODE_SIGNING_ALLOWED=NO ...`;
4. packs `Payload/iTeamTalk.app` into `iTeamTalk-unsigned.ipa` and uploads it as the
   artifact **iTeamTalk-unsigned-ipa**.

No source files are committed here: the client is built from the SDK's own, released
source tree, so the build always matches the SDK binaries.

## Result

- Bundle ID: `BearWare.dk.iTeamTalk5`
- Minimum iOS: 16.0
- Signature: none (unsigned, not Apple-signed)

## Warning

The downloaded SDK is the **30-day trial** edition, so binaries built from it stop
working 30 days after they are built. Registering / licensing the SDK with BearWare is
required for anything long-lived.
