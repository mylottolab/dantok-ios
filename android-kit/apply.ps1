# YajaTime / BossRepublic / Dangolbang Android kit - applies onto a copy of C:\dantok-app
#   apply-yaja.bat  -> C:\yajatime-app      (com.weaveapp.yajatime,     https://dantok.kr/yaja/)
#   apply-boss.bat  -> C:\bossrepublic-app  (com.weaveapp.bossrepublic, https://dantok.kr/boss/)
#   apply-dangolbang.bat -> C:\dangolbang-app (com.weaveapp.dangolbang, https://dangolbang.kr/)  2026-12-10
# Before: copy the whole folder C:\dantok-app -> C:\yajatime-app (or C:\bossrepublic-app)
param([Parameter(Mandatory=$true)][ValidateSet('yaja','boss','dangolbang')][string]$App)
$ErrorActionPreference = 'Stop'
$K = Split-Path -Parent $MyInvocation.MyCommand.Path
if ($App -eq 'yaja') {
  $R = 'C:\yajatime-app'; $ID = 'com.weaveapp.yajatime'; $URL = 'https://dantok.kr/yaja/'; $UA = 'DTApp/yaja'; $EN = 'YajaTime'
  $NAME = '&#xC57C;&#xC790;&#xD0C0;&#xC784;&#xACF5;&#xD654;&#xAD6D;'
} elseif ($App -eq 'dangolbang') {
  $R = 'C:\dangolbang-app'; $ID = 'com.weaveapp.dangolbang'; $URL = 'https://dangolbang.kr/'; $UA = 'DGBApp'; $EN = 'Dangolbang'
  $NAME = '&#xB2E8;&#xACE8;&#xBC29;'
} else {
  $R = 'C:\bossrepublic-app'; $ID = 'com.weaveapp.bossrepublic'; $URL = 'https://dantok.kr/boss/'; $UA = 'DTApp/boss'; $EN = 'BossRepublic'
  $NAME = 'BOSS&#xACF5;&#xD654;&#xAD6D;'
}
$T = "$R\android\app"
if (-not (Test-Path "$T\build.gradle")) { Write-Host "ERROR: $T\build.gradle not found. Copy C:\dantok-app to $R first."; exit 1 }
$utf8 = New-Object System.Text.UTF8Encoding $false

# 0) clean old build output (it still says com.weaveapp.dantok)
foreach ($d in @("$T\build", "$R\android\build", "$R\android\.gradle")) { if (Test-Path $d) { Remove-Item -Recurse -Force $d; Write-Host "removed $d" } }

# 1) build.gradle: applicationId + version 1 (1.0)  (namespace stays - it must match the java folders)
$p = "$T\build.gradle"; $s = [IO.File]::ReadAllText($p)
if ($s -notmatch 'applicationId\s+"[^"]+"') { Write-Host "ERROR: applicationId not found in build.gradle"; exit 1 }
$s = [regex]::Replace($s, 'applicationId\s+"[^"]+"', 'applicationId "' + $ID + '"')
$s = [regex]::Replace($s, 'versionCode\s+\d+', 'versionCode 1')
$s = [regex]::Replace($s, 'versionName\s+"[^"]*"', 'versionName "1.0"')
[IO.File]::WriteAllText($p, $s, $utf8); Write-Host "build.gradle -> $ID 1.0"

# 2) icons + splash: remove old .webp (png + webp together = "Duplicate resources"), then copy kit pngs
Get-ChildItem "$T\src\main\res" -Recurse -Include 'ic_launcher*.webp','splash.webp' -ErrorAction SilentlyContinue | ForEach-Object { Remove-Item -Force $_.FullName; Write-Host ("removed " + $_.FullName) }
Copy-Item -Recurse -Force "$K\$App\app\*" "$T\"
Write-Host "copied icons and splash"

# 3) strings.xml (app name written as XML character codes so this file stays ASCII)
$p = "$T\src\main\res\values\strings.xml"; $s = [IO.File]::ReadAllText($p)
$s = [regex]::Replace($s, '(<string name="app_name">)[^<]*(</string>)', '${1}' + $NAME + '${2}')
$s = [regex]::Replace($s, '(<string name="title_activity_main">)[^<]*(</string>)', '${1}' + $NAME + '${2}')
$s = [regex]::Replace($s, '(<string name="package_name">)[^<]*(</string>)', '${1}' + $ID + '${2}')
$s = [regex]::Replace($s, '(<string name="custom_url_scheme">)[^<]*(</string>)', '${1}' + $ID + '${2}')
[IO.File]::WriteAllText($p, $s, $utf8); Write-Host "strings.xml done"

# 4) capacitor.config.json: app id / name / first page + user agent mark (the web uses it to pick yaja_ / boss_ store products)
foreach ($p in @("$T\src\main\assets\capacitor.config.json", "$R\capacitor.config.json")) {
  if (-not (Test-Path $p)) { continue }
  $s = [IO.File]::ReadAllText($p)
  $s = [regex]::Replace($s, '"appId"\s*:\s*"[^"]*"', '"appId": "' + $ID + '"')
  $s = [regex]::Replace($s, '"appName"\s*:\s*"[^"]*"', '"appName": "' + $EN + '"')
  $s = [regex]::Replace($s, '"url"\s*:\s*"https://dantok\.kr/?[^"]*"', '"url": "' + $URL + '"')
  if ($App -eq 'dangolbang') {   # other web address: let the app open dangolbang.kr (and the Daum address search) instead of dantok.kr
    $s = $s -replace '"dantok\.kr"', '"dangolbang.kr"' -replace '"\*\.dantok\.kr"', '"*.dangolbang.kr", "t1.daumcdn.net", "postcode.map.daum.net", "*.daum.net"'
  }
  if ($s -match '"appendUserAgent"') { $s = [regex]::Replace($s, '"appendUserAgent"\s*:\s*"[^"]*"', '"appendUserAgent": "' + $UA + '"') }
  else { $s = $s -replace '^\s*\{', ('{' + "`n" + '  "appendUserAgent": "' + $UA + '",') }
  [IO.File]::WriteAllText($p, $s, $utf8); Write-Host "$p done"
}
$a = "$T\src\main\assets\capacitor.config.json"
if (-not (Select-String -Path $a -Pattern ([regex]::Escape($URL)) -Quiet)) { Write-Host "WARNING: first page address was not changed in $a - tell Claude what its server url line says" }

# 4b) dangolbang: calls (microphone / camera) - add the permissions if the copied app does not have them yet
if ($App -eq 'dangolbang') {
  $p = "$T\src\main\AndroidManifest.xml"; $s = [IO.File]::ReadAllText($p)
  foreach ($perm in @('android.permission.RECORD_AUDIO', 'android.permission.MODIFY_AUDIO_SETTINGS', 'android.permission.CAMERA', 'android.permission.POST_NOTIFICATIONS')) {
    if ($s -notmatch [regex]::Escape($perm)) { $s = $s -replace '(<application)', ('<uses-permission android:name="' + $perm + '" />' + "`n    " + '$1'); Write-Host "added $perm" }
  }
  [IO.File]::WriteAllText($p, $s, $utf8)
}

# 5) check google-services.json
if (-not (Test-Path "$T\google-services.json")) { Write-Host "WARNING: google-services.json missing in $T" }
elseif (-not (Select-String -Path "$T\google-services.json" -Pattern $ID -Quiet)) { Write-Host "WARNING: google-services.json does not include $ID - download it again from Firebase (after adding the Android app $ID)" }
else { Write-Host "google-services.json OK" }

Write-Host ""
Write-Host "DONE. Open $R\android in Android Studio -> File > Sync Project with Gradle Files -> Build > Generate Signed App Bundle."
Write-Host "Signing key: NEW app -> Create new -> C:\keys\$EN-upload.jks (first release only; next time Choose existing). Keep the passwords yourself."
