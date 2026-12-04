# 야자타임공화국 iOS 앱 껍데기 (com.weaveapp.yajatime)

- 부제: 야자타임단톡방 · 화면: https://dantok.kr/yaja/ (단톡방과 같은 서버 · 같은 방 화면)
- 단톡방 iOS 와 같은 껍데기입니다. 이 폴더(yaja/)만 다르고, Codemagic 은 저장소 맨 위 codemagic.yaml 의 워크플로 **"야자타임공화국 iOS → TestFlight"** 로 만듭니다.
- 앱이 하는 일: ① 알림(Firebase) ② 애플 결제. 화면은 단톡방 앱으로 여기고(ALIAS_APP='dantok'), 스토어 상품 번호만 **yaja_…** 를 씁니다.

## 처음 한 번 (이미화 님)
1. **Apple Developer → Identifiers → ＋ App IDs**: Bundle ID `com.weaveapp.yajatime` · 이름 야자타임공화국 · Capabilities 에서 **Push Notifications** 켜기
2. **App Store Connect → 앱 → ＋ 새로운 앱**: 플랫폼 iOS · 이름 야자타임공화국 · 기본 언어 한국어 · 번들 ID `com.weaveapp.yajatime` · SKU `yaja`
3. **Firebase**(단톡방과 같은 프로젝트) → 프로젝트 설정 → 앱 추가 → iOS → 번들 ID `com.weaveapp.yajatime`
   → `GoogleService-Info.plist` 를 받아 GitHub 저장소 dantok-ios 의 **yaja/ 폴더**에 올립니다 (Add file → Upload files). ⚠ 채팅에 붙이지 마세요.
   → 같은 화면 **Cloud Messaging → Apple 앱 구성**에 단톡방에 넣은 APNs 인증 키(.p8)를 이 앱에도 올립니다.
4. **Codemagic** → 단톡방(dantok-ios) 앱 → Start new build → 워크플로 **야자타임공화국 iOS → TestFlight**

## 애플 결제 상품 (모두 「비갱신 구독」 · 단톡방과 같은 값)
| 애플 상품 ID | 이름 | 값 |
|---|---|---|
| yaja_room_1y_nr | 방 이용 1년 연장 | 9,900원 |
| yaja_room_10g_nr | 방 저장 공간 +10GB · 1년 | 7,900원 |
| yaja_gal_5g_nr | 내 갤러리 5GB · 1년 | 4,900원 |
| yaja_gal_15g_nr | 내 갤러리 15GB · 1년 | 9,900원 |

서버(aliascall-google-verify)는 yaja_… 상품을 단톡방 dantok_… 상품과 같은 것으로 처리합니다.
