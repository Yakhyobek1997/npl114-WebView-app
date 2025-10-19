# NPL114App (React Native WebView)

Bu zip ichida **App.js**, **package.json**, Android va iOS uchun kerakli fayllar (Manifest, network security config, Info.plist snippet) tayyorlangan.

> Eslatma: Bu to‘liq `react-native init` generatsiya qilingan loyiha emas. Eng to‘g‘ri ishlashi uchun quyidagi usuldan foydalaning.

## Tez start (tavsiya etiladi)

1) Yangi RN loyihasini yaratish (0.73.x):
```bash
npx react-native@latest init NPL114App --version 0.73.0
```

2) Ushbu zipdagi fayllarni yangi loyihangizga **ustiga yozing**:
- `App.js`
- `package.json` (xohlasangiz `dependencies` bo‘limini qo‘lda birlashtiring)
- `index.js`, `app.json`
- `android/app/src/main/AndroidManifest.xml`
- `android/app/src/main/res/xml/network_security_config.xml`
- `android/app/src/main/res/values/strings.xml`
- `android/app/build.gradle`
- `ios/NPL114App/Info.plist` (Mac/iOS bo‘lsa)

3) Paketlarni o‘rnating:
```bash
npm install
# yoki
yarn
```

4) Android ishga tushiring:
```bash
npm start   # 1-terminal: Metro
npx react-native run-android  # 2-terminal
```

Agar xatolik bo‘lsa:
```bash
npx react-native start --reset-cache
cd android && ./gradlew clean && cd ..
npx react-native run-android
```

5) iOS (faqat Mac):
```bash
npm start
npx react-native run-ios
```

## Muhim eslatmalar

- `AndroidManifest.xml` da `INTERNET` ruxsati va `network_security_config.xml` mavjud.
- Cleartext (HTTP) trafik ruxsatlari qo‘yilgan. HTTPS sayt ishlatish tavsiya etiladi.
- Faqat WebView bilan sayt yuklash uchun sozlangan. Keyinchalik Splash, Icon, Push qo‘shishingiz mumkin.

## Skriptlar

```json
{
  "scripts": {
    "android": "react-native run-android",
    "ios": "react-native run-ios",
    "start": "react-native start",
    "test": "jest",
    "lint": "eslint ."
  }
}
```

## Qo‘shimcha

Release build:
```bash
cd android
./gradlew assembleRelease
# APK: android/app/build/outputs/apk/release/app-release.apk
```

Savol bo‘lsa, xatolik screenshotini va ishlatgan buyruqlaringizni yuboring.