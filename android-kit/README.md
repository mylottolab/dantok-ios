# 야자타임공화국 · BOSS공화국 — 안드로이드 키트

단톡방 안드로이드(`C:\dantok-app`)를 복사해서 이름 · 아이콘 · 첫 화면만 바꿉니다. 화면은 단톡방과 같은 dantok.kr 입니다.

| 앱 | 패키지 | 폴더 | 첫 화면 | 실행 파일 |
|---|---|---|---|---|
| 야자타임공화국 | com.weaveapp.yajatime | C:\yajatime-app | https://dantok.kr/yaja/ | apply-yaja.bat |
| BOSS공화국 | com.weaveapp.bossrepublic | C:\bossrepublic-app | https://dantok.kr/boss/ | apply-boss.bat |

## 앱마다 한 번씩
1. `C:\dantok-app` 폴더를 통째로 복사해서 이름을 `C:\yajatime-app` (BOSS는 `C:\bossrepublic-app`)으로 바꿉니다.
2. Firebase(단톡방과 같은 프로젝트) → 프로젝트 설정 → 앱 추가 → Android → 패키지 이름 위 표대로
   → `google-services.json` 을 받아 `C:\yajatime-app\android\app\` 에 넣습니다(단톡방 것은 덮어씁니다). ⚠ 채팅에 붙이지 마세요.
3. 이 폴더(android-kit)를 받아 `apply-yaja.bat` (BOSS는 `apply-boss.bat`)를 두 번 눌러 실행합니다. 끝에 DONE 이 나오면 됩니다.
4. Android Studio 로 `C:\yajatime-app\android` 열기 → Sync → Build → Generate Signed App Bundle
   - 서명 키: **새 앱이라 이번 한 번만 Create new** → `C:\keys\YajaTime-upload.jks` (BOSS는 `C:\keys\BossRepublic-upload.jks`). 비밀번호는 직접 보관하세요.
   - 다음 버전부터는 늘 **Choose existing** 으로 이 파일을 고릅니다.

## 바뀌는 것
- applicationId · 버전 1 (1.0) · 앱 이름 · 아이콘(적응형 포함) · 시작 그림
- capacitor.config.json: 첫 화면 주소 + 이름표 `DTApp/yaja` · `DTApp/boss` (화면이 이 이름표를 보고 스토어 상품 yaja_ · boss_ 를 고릅니다)

## 플레이 콘솔에 만들 상품 (인앱 · 단톡방과 같은 값)
| 상품 ID (야자) | 상품 ID (BOSS) | 이름 | 값 |
|---|---|---|---|
| yaja_room_1y | boss_room_1y | 방 이용 1년 연장 | 9,900원 |
| yaja_room_10g | boss_room_10g | 방 저장 공간 +10GB · 1년 | 7,900원 |
| yaja_gal_5g | boss_gal_5g | 내 갤러리 5GB · 1년 | 4,900원 |
| yaja_gal_15g | boss_gal_15g | 내 갤러리 15GB · 1년 | 9,900원 |

`<앱>/PlayIcon_512.png` = 플레이 스토어 아이콘.

---

# 🏠 단골방 (2026-12-10)

| 앱 | 패키지 | 폴더 | 첫 화면 | 실행 파일 |
|---|---|---|---|---|
| 단골방 | com.weaveapp.dangolbang | C:\dangolbang-app | https://dangolbang.kr/ | apply-dangolbang.bat |

순서는 위와 같습니다.
1. `C:\dantok-app` 폴더를 통째로 복사 → 이름을 `C:\dangolbang-app` 으로.
2. Firebase(단톡방과 같은 프로젝트) → 앱 추가 → Android → 패키지 `com.weaveapp.dangolbang` → `google-services.json` 을 `C:\dangolbang-app\android\app\` 에 넣기. ⚠ 채팅에 붙이지 마세요.
3. `apply-dangolbang.bat` 두 번 눌러 실행 → 끝에 DONE.
4. Android Studio → `C:\dangolbang-app\android` 열기 → Sync → Build → Generate Signed App Bundle
   → 새 앱이라 **Create new** → `C:\keys\Dangolbang-upload.jks` (다음부터는 Choose existing).

바뀌는 것: 패키지 · 버전 1 (1.0) · 이름 「단골방」 · 아이콘 · 시작 그림 · 첫 화면 dangolbang.kr · 이름표 `DGBApp`(화면이 이것으로 단골방 앱인 줄 압니다).

플레이 콘솔 인앱 상품(내부 테스트에 AAB 를 올린 뒤 등록): dangolbang_room_1y 9,900 · dangolbang_plus_1y 19,800 · dangolbang_premium_1y 33,000 · dangolbang_voice_300 3,300 · dangolbang_video_100 3,300 · dangolbang_store_1g 1,100.
