# NPL114 App - Play Store va App Store ga Joylashtirish Qo'llanmasi

## 📱 Google Play Store (Android)

### 1. Tayyorgarlik

#### A. Google Play Console hisobi
1. [Google Play Console](https://play.google.com/console) ga kiring
2. Yangi hisob yarating ($25 bir martalik to'lov kerak)
3. Developer hisobingizni to'ldiring

#### B. Keystore (Signing Key) yarating
Dasturni imzolash uchun xavfsiz kalit kerak:

```powershell
cd android/app
keytool -genkeypair -v -storetype PKCS12 -keystore npl114-release.keystore -alias npl114-key -keyalg RSA -keysize 2048 -validity 10000
```

**MUHIM:** 
- Parolni yaxshi eslab qoling!
- `npl114-release.keystore` faylini xavfsiz joyda saqlang!
- Agar keystore yo'qolsa, dasturni yangilab bo'lmaydi!

#### C. Gradle sozlamalari

1. `android/gradle.properties` fayliga qo'shing:
```properties
MYAPP_UPLOAD_STORE_FILE=npl114-release.keystore
MYAPP_UPLOAD_KEY_ALIAS=npl114-key
MYAPP_UPLOAD_STORE_PASSWORD=sizning_parolingiz
MYAPP_UPLOAD_KEY_PASSWORD=sizning_parolingiz
```

2. `android/app/build.gradle` faylida signing config qo'shing:
```gradle
android {
    ...
    signingConfigs {
        release {
            if (project.hasProperty('MYAPP_UPLOAD_STORE_FILE')) {
                storeFile file(MYAPP_UPLOAD_STORE_FILE)
                storePassword MYAPP_UPLOAD_STORE_PASSWORD
                keyAlias MYAPP_UPLOAD_KEY_ALIAS
                keyPassword MYAPP_UPLOAD_KEY_PASSWORD
            }
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro"
        }
    }
}
```

### 2. Release APK/AAB Yaratish

#### AAB (Android App Bundle) - Tavsiya etiladi
```powershell
cd android
.\gradlew bundleRelease
```
Fayl joylashuvi: `android/app/build/outputs/bundle/release/app-release.aab`

#### APK (yoki)
```powershell
cd android
.\gradlew assembleRelease
```
Fayl joylashuvi: `android/app/build/outputs/apk/release/app-release.apk`

### 3. Google Play Console ga Yuklash

1. **Play Console** ga kiring
2. **Create app** tugmasini bosing
3. Dastur ma'lumotlarini to'ldiring:
   - **App name**: NPL114
   - **Default language**: Korean (한국어)
   - **App or game**: App
   - **Free or paid**: Free

4. **Store settings** bo'limini to'ldiring:
   - App category: tanlang (masalan, Tools)
   - Email: support emailingiz

5. **App content** bo'limini to'ldiring:
   - Privacy policy (agar veb-sayt bor bo'lsa)
   - Ads (reklama bormi?)
   - Target audience (yoshlar oralig'i)
   - Content rating

6. **Production** → **Create new release**:
   - AAB faylni yuklang
   - Release notes yozing (koreyschada)
   - **Save** → **Review release** → **Start rollout to Production**

### 4. Kerakli Materiallar

#### Skrinshot'lar (har biri uchun 2-8 ta):
- **Phone**: 1080x1920 px (16:9)
- **Tablet** (ixtiyoriy): 1536x2048 px

#### Feature graphic:
- O'lcham: 1024x500 px
- Format: PNG yoki JPG

#### App icon:
- O'lcham: 512x512 px
- Format: PNG (32-bit)

### 5. Tekshiruv
- Google 1-2 kun ichida tekshiradi
- Tasdiqlangandan keyin Play Store'da paydo bo'ladi

---

## 🍎 App Store (iOS)

### ⚠️ MUHIM: iOS uchun macOS kerak!

Windows'da iOS dasturini qurish mumkin emas. iOS uchun sizga kerak:
- macOS kompyuter (iMac, MacBook)
- Xcode (App Store'dan bepul)
- Apple Developer hisobi ($99/yil)

### iOS uchun bosqichlar (macOS'da):

#### 1. Apple Developer hisobi
1. [Apple Developer](https://developer.apple.com) ga a'zo bo'ling ($99/yil)
2. Certificates, IDs va Profiles sozlang

#### 2. Xcode'da ochish
```bash
cd ios
pod install
open NPL114App.xcworkspace
```

#### 3. Bundle Identifier sozlash
Xcode'da:
- **TARGETS** → NPL114App
- **General** → **Bundle Identifier**: `com.npl114.app`

#### 4. Signing & Capabilities
- **Team**: Apple Developer hisobingizni tanlang
- **Automatically manage signing**: belgilang

#### 5. Archive yaratish
- Xcode → **Product** → **Archive**
- Archive tayyor bo'lgach → **Distribute App**
- **App Store Connect** ni tanlang

#### 6. App Store Connect
1. [App Store Connect](https://appstoreconnect.apple.com) ga kiring
2. **My Apps** → **+** → **New App**
3. Ma'lumotlarni to'ldiring:
   - Name: NPL114
   - Primary Language: Korean
   - Bundle ID: tanlang
   - SKU: npl114app

4. App Information:
   - Privacy Policy URL
   - Category
   - Screenshots (iPhone 6.7", 6.5", 5.5")
   - Description (koreyschada)

5. **Submit for Review**

#### 7. Tekshiruv
- Apple 1-3 kun ichida ko'rib chiqadi
- Tasdiqlangandan keyin App Store'da paydo bo'ladi

---

## 🚀 Tezkor Yo'l (Faqat Android - Windows'da)

### Eng oddiy usul - APK yaratib, test qilish:

```powershell
# 1. Release APK yarating
cd android
.\gradlew assembleRelease
cd ..

# 2. APK faylni topish
explorer android\app\build\outputs\apk\release\
```

Bu APK ni:
- ✅ Do'stlaringizga Direct yuborishingiz mumkin
- ✅ Telefonlarga o'rnatishingiz mumkin (Settings → Security → Unknown sources)
- ❌ Lekin Play Store'ga yuklash uchun imzolangan AAB kerak

---

## 📋 Checklist

### Play Store uchun:
- [ ] Google Play Console hisobi ($25)
- [ ] Release keystore yaratilgan
- [ ] AAB/APK yaratilgan va imzolangan
- [ ] Skrinshot'lar tayyorlangan (min 2 ta)
- [ ] Feature graphic tayyorlangan
- [ ] App icon 512x512 px
- [ ] Privacy policy (agar kerak bo'lsa)
- [ ] Release notes (koreyschada)

### App Store uchun:
- [ ] Apple Developer hisobi ($99/yil)
- [ ] macOS kompyuter
- [ ] Xcode o'rnatilgan
- [ ] Certificates sozlangan
- [ ] Screenshots (3 xil o'lcham)
- [ ] App description (koreyschada)
- [ ] Privacy policy

---

## 💡 Maslahatlar

1. **Birinchi iOS, keyin Android**: iOS tekshiruv qattiqroq, avval uni yuboring
2. **Beta Testing**: Google Play → Internal Testing orqali avval test qiling
3. **Versiya raqamlari**: Har safar yangilashda `versionCode` va `versionName` ni oshiring
4. **Privacy Policy**: Agar foydalanuvchi ma'lumotlarini to'plasangiz, kerak
5. **Screenshots**: Dasturning asosiy funksiyalarini ko'rsating
6. **Keywords**: Korean tilida yaxshi kalit so'zlar qo'shing

---

## 🛠 Keyingi Yangilanishlar

Dasturni yangilash uchun:

1. `android/app/build.gradle` da version oshiring:
```gradle
versionCode 2  // 1 edi
versionName "1.1.0"  // "1.0.0" edi
```

2. Yangi AAB/APK yarating
3. Play Console → Production → Create new release
4. Yangi faylni yuklang
5. Release notes yozing
6. Submit

---

## 📞 Yordam

- [Google Play Console Qo'llanma](https://support.google.com/googleplay/android-developer)
- [App Store Connect Qo'llanma](https://developer.apple.com/app-store-connect/)
- [React Native Publishing](https://reactnative.dev/docs/signed-apk-android)

Omad! 🚀

