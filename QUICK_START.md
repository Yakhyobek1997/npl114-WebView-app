# NPL114 - Tez Boshlash

## 🚀 Play Store ga Joylashtirish (Eng Tez Yo'l)

### 1️⃣ Google Play Console Hisobi Oching
- Havola: https://play.google.com/console
- To'lov: $25 (bir martalik)
- Vaqt: 10-15 daqiqa

### 2️⃣ Keystore (Imzo Kaliti) Yarating

```powershell
cd android/app
keytool -genkeypair -v -storetype PKCS12 -keystore npl114-release.keystore -alias npl114-key -keyalg RSA -keysize 2048 -validity 10000
```

**Parolni yaxshi eslab qoling!** ⚠️

### 3️⃣ Gradle Properties Sozlang

`android/gradle.properties` faylini oching va oxiriga qo'shing:

```properties
MYAPP_UPLOAD_STORE_FILE=npl114-release.keystore
MYAPP_UPLOAD_KEY_ALIAS=npl114-key
MYAPP_UPLOAD_STORE_PASSWORD=SIZNING_PAROL
MYAPP_UPLOAD_KEY_PASSWORD=SIZNING_PAROL
```

### 4️⃣ AAB (App Bundle) Yarating

```powershell
cd android
.\gradlew bundleRelease
```

Fayl: `android/app/build/outputs/bundle/release/app-release.aab`

### 5️⃣ Play Console ga Yuklang

1. **Create app** → Dastur ma'lumotlarini to'ldiring
2. **Production** → **Create new release**
3. AAB faylni yuklang
4. **Review and rollout**

### ✅ Tayyor!
1-3 kun ichida Google tekshiradi va dastur Play Store'da paydo bo'ladi!

---

## 🍎 App Store (iOS) - macOS Kerak!

Windows'da iOS dasturi yaratib bo'lmaydi. Sizga kerak:
- macOS (iMac, MacBook)
- Apple Developer hisobi ($99/yil)
- Xcode

Batafsil: `PUBLISH_GUIDE.md` faylini o'qing.

---

## 📱 Oddiy Test APK (Play Store'siz)

Faqat test qilish uchun oddiy APK yarating:

```powershell
.\build-release.ps1
```

Bu APK ni:
- ✅ Telegram orqali yuborishingiz mumkin
- ✅ Telefonlarga o'rnatishingiz mumkin
- ❌ Play Store'ga yuklab bo'lmaydi

---

## 📋 Kerakli Materiallar

### Rasimlar:
- **Screenshots**: 2-8 ta (1080x1920 px)
- **Feature graphic**: 1 ta (1024x500 px)
- **Icon**: 1 ta (512x512 px)

### Matnlar (Koreyschada):
- **Title**: NPL114
- **Short description**: 50 belgigacha
- **Full description**: 4000 belgigacha
- **Release notes**: Nima yangi?

---

## 💰 Narxlar

| Platforma | Bir martalik | Yillik | Jami (1-yil) |
|-----------|-------------|---------|--------------|
| Google Play | $25 | - | $25 |
| App Store | - | $99 | $99 |
| **JAMI** | **$25** | **$99** | **$124** |

---

## ⏱ Vaqt Jadvali

| Bosqich | Vaqt |
|---------|------|
| Keystore yaratish | 5 daqiqa |
| AAB yaratish | 3-5 daqiqa |
| Play Console sozlash | 30-60 daqiqa |
| Google tekshiruvi | 1-3 kun |
| **JAMI** | **~2-4 kun** |

---

## 🆘 Yordam

Muammo bo'lsa:
1. `PUBLISH_GUIDE.md` - To'liq qo'llanma
2. `UPDATE_LOGO.md` - Logo o'rnatish
3. Google Play Help: https://support.google.com/googleplay/android-developer

Omad! 🚀

