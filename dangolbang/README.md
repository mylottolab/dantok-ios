# 🏠 단골방 iOS 앱 껍데기 (com.weaveapp.dangolbang)

- 화면: https://dangolbang.kr/ (dangolbang 저장소 docs/). 화면 수정은 웹만 고치면 됩니다.
- 단톡방 iOS 와 같은 껍데기입니다. 이 폴더(dangolbang/)만 다르고, Codemagic 은 저장소 맨 위 codemagic.yaml 의 워크플로 **"단골방 iOS → TestFlight"** 로 만듭니다.
- 앱이 하는 일: ① 알림(Firebase → dgb.js pushSync → dgb_push) ② 애플 결제(→ aliascall-google-verify → dgb_pass_grant). 화면에 `window.ALIAS_APP='dangolbang'` 을 넣습니다.

## 처음 한 번 (이미화 님)
1. Apple Developer → Identifiers: `com.weaveapp.dangolbang` (Push Notifications 켜기) — 2026-12-10 했음
2. App Store Connect 앱 · 상품 6개 — 2026-12-10 했음
3. **Firebase**(단톡방과 같은 프로젝트) → 프로젝트 설정 → 앱 추가 → iOS → 번들 ID `com.weaveapp.dangolbang`
   → `GoogleService-Info.plist` 를 받아 GitHub 저장소 dantok-ios 의 **dangolbang/ 폴더**에 올립니다 (Add file → Upload files). ⚠ 채팅에 붙이지 마세요.
   → 같은 화면 **Cloud Messaging → Apple 앱 구성**에 단톡방에 넣은 APNs 인증 키(.p8)를 이 앱에도 올립니다.
4. **Codemagic** → 단톡방(dantok-ios) 앱 → Start new build → 워크플로 **단골방 iOS → TestFlight**

## 애플 결제 상품
| 애플 상품 ID | 유형 | 이름 | 값 |
|---|---|---|---|
| dangolbang_room_1y_nr | 비갱신형 구독 | 단골방 기본형 1년 | 9,900원 |
| dangolbang_plus_1y_nr | 비갱신형 구독 | 단골방 실용형 1년 | 19,800원 |
| dangolbang_premium_1y_nr | 비갱신형 구독 | 단골방 프리미엄형 1년 | 33,000원 |
| dangolbang_voice_300_nr | 소모성 | 통화 보충 300분 | 3,300원 |
| dangolbang_video_100_nr | 소모성 | 영상통화 보충 100분 | 3,300원 |
| dangolbang_store_1g_nr | 소모성 | 사진 보관 보충 1GB | 1,100원 |

화면은 `dangolbang_plus_1y` 처럼 부르고, 앱이 끝에 `_nr` 를 붙여 애플에서 찾습니다.
