# NPL114 App - Release APK Yaratish Skripti
# Ushbu skript Play Store uchun tayyor APK yaratadi

Write-Host "`n=== NPL114 Release APK Yaratish ===" -ForegroundColor Cyan
Write-Host "Loyiha: NPL114 (Korean WebView App)" -ForegroundColor Gray

# 1. Clean build
Write-Host "`n[1/4] Build cache'ni tozalash..." -ForegroundColor Yellow
cd android
.\gradlew clean
cd ..

# 2. Generate release APK
Write-Host "`n[2/4] Release APK yaratilmoqda..." -ForegroundColor Yellow
Write-Host "Bu 2-5 daqiqa olishi mumkin..." -ForegroundColor Gray
cd android

# Check if keystore exists
if (Test-Path "app/npl114-release.keystore") {
    Write-Host "✓ Keystore topildi, imzolangan APK yaratilmoqda..." -ForegroundColor Green
    .\gradlew assembleRelease
} else {
    Write-Host "⚠ Keystore topilmadi. Imzolanmagan APK yaratilmoqda..." -ForegroundColor Yellow
    Write-Host "Play Store uchun keystore yaratish kerak!" -ForegroundColor Red
    Write-Host "Qo'llanma: PUBLISH_GUIDE.md faylini o'qing`n" -ForegroundColor Cyan
    .\gradlew assembleRelease
}

cd ..

# 3. Find APK
Write-Host "`n[3/4] APK fayl tekshirilmoqda..." -ForegroundColor Yellow
$apkPath = "android\app\build\outputs\apk\release\app-release.apk"

if (Test-Path $apkPath) {
    $apkSize = (Get-Item $apkPath).Length / 1MB
    Write-Host "✓ APK muvaffaqiyatli yaratildi!" -ForegroundColor Green
    Write-Host "  Joylashuv: $apkPath" -ForegroundColor Cyan
    Write-Host "  O'lcham: $([math]::Round($apkSize, 2)) MB" -ForegroundColor Cyan
} else {
    Write-Host "✗ APK yaratilmadi! Xatolikni tekshiring." -ForegroundColor Red
    exit 1
}

# 4. Open folder
Write-Host "`n[4/4] APK papkasini ochish..." -ForegroundColor Yellow
explorer "android\app\build\outputs\apk\release\"

Write-Host "`n=== Tayyor! ===" -ForegroundColor Green
Write-Host "`nKeyingi qadamlar:" -ForegroundColor Cyan
Write-Host "1. APK faylni test qiling (telefoningizga o'rnating)" -ForegroundColor White
Write-Host "2. Play Store uchun imzolangan AAB yarating:" -ForegroundColor White
Write-Host "   cd android && .\gradlew bundleRelease" -ForegroundColor Gray
Write-Host "3. PUBLISH_GUIDE.md faylini o'qing`n" -ForegroundColor White

