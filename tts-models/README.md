# TTS models (downloaded by the Korean TalkBack TTS app)

These large files are NOT needed to build the iTeamTalk / Korean YouTube `.ipa` apps.
They are here only so the slim Android app **한국어 토크백 TTS (KoreanTalkBackTTS v1.1)**
can download its voice model over HTTPS on first launch:

    https://raw.githubusercontent.com/i75332975-creator/iteamtalk-ipa-build/main/tts-models/supertonic-ko-v1.1/<file>

The app stores the files in its private storage (`filesDir/supertonic-ko-v1.1/`) and
checks each file's exact byte size before using it.

## supertonic-ko-v1.1

Supertonic 3 Korean int8 TTS model (`sherpa-onnx-supertonic-3-tts-int8-2026-05-11`),
44.1 kHz, 10 speakers. License: MIT (Supertone Inc.) — see `LICENSE-supertonic.txt`.

| file | bytes |
| --- | ---: |
| tts.json | 8,253 |
| unicode_indexer.bin | 262,144 |
| voice.bin | 517,168 |
| duration_predictor.int8.onnx | 3,700,147 |
| vocoder.int8.onnx | 25,991,073 |
| text_encoder.int8.onnx | 36,416,150 |
| vector_estimator.int8.onnx | 78,400,833 |
| **total** | **145,295,768** |
