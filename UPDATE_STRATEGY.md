# NPL114 App - Yangilanish Strategiyasi

## 🌐 Veb-Sayt Yangilanganda

### ✅ APP YANGILASH SHART EMAS!

Sizning dasturingiz **WebView** ishlatadi, ya'ni:
- App ichida brauzer kabi ishlaydi
- To'g'ridan-to'g'ri https://www.npl114.com dan ma'lumot oladi
- Veb-sayt o'zgarganda, app avtomatik yangi kontentni ko'rsatadi

### Misol:

```
Veb-sayt: www.npl114.com
├─ Yangi mahsulot qo'shildi ✓ → App'da darhol ko'rinadi
├─ Dizayn o'zgartirildi ✓ → App'da darhol o'zgaradi
├─ Yangi sahifa qo'shildi ✓ → App'da darhol mavjud
└─ Narxlar yangilandi ✓ → App'da darhol yangilanadi
```

**Foydalanuvchi nimani qilishi kerak?**
- HECH NARSA! 😊
- App'ni qayta ochganda yangi kontent ko'rinadi
- Play Store'dan yangilash kerak emas

---

## 📱 APP Yangilash Qachon Kerak?

### Faqat bu holatlarda app versiyasini yangilash kerak:

#### 1️⃣ **Dizayn yoki funksiya o'zgarsa**
```javascript
// App.js faylida o'zgarish
- <Text>로딩 중...</Text>
+ <Text>잠시만 기다려주세요...</Text>  // Matn o'zgardi
```
→ **Yangi app versiyasi kerak** ✅

#### 2️⃣ **Veb-sayt URL o'zgarsa**
```javascript
// App.js
- const WEBSITE_URL = 'https://www.npl114.com';
+ const WEBSITE_URL = 'https://www.newsite.com';  // URL o'zgardi
```
→ **Yangi app versiyasi kerak** ✅

#### 3️⃣ **Yangi funksiya qo'shilsa**
```javascript
// App.js - yangi push notification
+ import PushNotification from 'react-native-push-notification';
```
→ **Yangi app versiyasi kerak** ✅

#### 4️⃣ **Logo yoki app nomi o'zgarsa**
```
- NPL114
+ NPL114 Pro
```
→ **Yangi app versiyasi kerak** ✅

#### 5️⃣ **Xato tuzatish (bug fix)**
```javascript
// Xato tuzatildi
- if (loading = true)  // Xato
+ if (loading === true)  // To'g'ri
```
→ **Yangi app versiyasi kerak** ✅

---

## 🔄 APP Versiyasini Yangilash Jarayoni

### 1️⃣ Version raqamini oshiring

`android/app/build.gradle`:
```gradle
defaultConfig {
    applicationId "com.npl114app"
    versionCode 2        // 1 → 2 (har doim +1)
    versionName "1.1.0"  // "1.0.0" → "1.1.0"
}
```

`ios/NPL114App/Info.plist`:
```xml
<key>CFBundleShortVersionString</key>
<string>1.1.0</string>
<key>CFBundleVersion</key>
<string>2</string>
```

### 2️⃣ AAB/APK yarating

**Android:**
```powershell
cd android
.\gradlew bundleRelease  # Play Store uchun
# yoki
.\gradlew assembleRelease  # APK uchun
```

**iOS (macOS'da):**
```bash
# Xcode'da Product → Archive
```

### 3️⃣ Play Console/App Store'ga yuklang

**Google Play:**
1. Play Console → Production
2. Create new release
3. AAB faylni yuklang
4. Release notes yozing:
   ```
   버전 1.1.0
   - 성능 개선
   - 버그 수정
   ```
5. Submit

**App Store:**
1. App Store Connect → My Apps
2. + Version or Platform → iOS
3. Archive'ni yuklang
4. Submit for Review

### 4️⃣ Foydalanuvchilar yangilaydi

- **Android**: Play Store → Update
- **iOS**: App Store → Update

---

## 📊 Versiya Raqamlari Qoidasi

### Semantic Versioning: `MAJOR.MINOR.PATCH`

```
1.0.0 → Birinchi versiya (Release)
1.0.1 → Kichik bug fix
1.1.0 → Yangi funksiya qo'shildi
2.0.0 → Katta o'zgarishlar
```

**Misol:**
```
1.0.0 → Birinchi chiqish
1.0.1 → Yuklanish xatosi tuzatildi
1.1.0 → Push notification qo'shildi
1.2.0 → Dark mode qo'shildi
2.0.0 → Butunlay yangi dizayn
```

---

## 🎯 Eng Yaxshi Amaliyot

### Veb-Sayt Yangilanishlar (APP yangilash kerak emas)
✅ Kontentni o'zgartirish
✅ Mahsulot qo'shish/o'chirish
✅ Narxlarni yangilash
✅ Sahifalar qo'shish
✅ CSS/Dizayn o'zgartirish
✅ Rasm almashish
✅ Matnni tahrirlash

### APP Yangilanishlar (Versiya chiqarish kerak)
🔄 App rangini o'zgartirish
🔄 Logo o'zgartirish
🔄 Loading matnini o'zgartirish
🔄 URL o'zgartirish
🔄 Yangi native funksiya
🔄 Performance yaxshilash
🔄 Bug fix

---

## 💡 Maslahat: Minimal Yangilanishlar

### Strategiya:
1. **Ko'p o'zgarishlarni jamlab yangilang**
   - ❌ Har haftada yangi versiya
   - ✅ 2-3 oyda bir marta katta yangilanish

2. **Veb-saytda o'zgartiring**
   - Iloji boricha veb-saytda o'zgartirish qiling
   - Faqat zarur bo'lganda app'ni yangilang

3. **Automatic Updates**
   - Android va iOS avtomatik yangilaydi
   - Majburiy yangilanish yo'q

---

## 📱 Real Misol

### Scenario 1: Veb-sayt yangilandi
```
📅 Dushanba: Veb-saytga yangi mahsulot qo'shildi
👤 Foydalanuvchi: App'ni ochdi
✓ Darhol yangi mahsulot ko'rindi
📲 Action: HECH NARSA qilish shart emas!
```

### Scenario 2: Loading matnini o'zgartirish
```
📅 Dushanba: "로딩 중..." → "잠시만요..." o'zgartirdik
👨‍💻 Developer: 
   1. App.js'da o'zgartirish
   2. versionCode: 1 → 2
   3. AAB yaratish
   4. Play Store'ga yuklash
👤 Foydalanuvchi: Play Store'dan update qiladi
✓ Yangi matn ko'rinadi
```

### Scenario 3: Veb-sayt URL o'zgardi
```
📅 Dushanba: www.npl114.com → www.npl114.co.kr
👨‍💻 Developer:
   1. App.js: WEBSITE_URL o'zgartirish
   2. versionCode: 2 → 3
   3. AAB/APK yaratish
   4. Play Store/App Store'ga yuklash
👤 Foydalanuvchi: Update qiladi
✓ Yangi URL'dan ochiladi
```

---

## 🚀 Xulosa

| O'zgarish | App Yangilash Kerak? | Sabab |
|-----------|---------------------|-------|
| Veb-sayt kontenti | ❌ Yo'q | WebView avtomatik ko'rsatadi |
| Veb-sayt dizayni | ❌ Yo'q | Brauzerda ochgandek |
| Mahsulot qo'shish | ❌ Yo'q | Server-side o'zgarish |
| App logo | ✅ Ha | Native resurs |
| Loading matni | ✅ Ha | App kodida |
| Veb-sayt URL | ✅ Ha | App kodida |
| Push notification | ✅ Ha | Yangi funksiya |
| Bug fix | ✅ Ha | Kod o'zgarishi |

---

## 📞 Tezkor Test

Agar shubha bo'lsa:

```powershell
# 1. Faqat veb-saytni o'zgartiring
# 2. App'ni ochib ko'ring
# 3. Agar ko'rinsa → App yangilash shart emas! ✅
# 4. Agar ko'rinmasa → App yangilash kerak 🔄
```

---

**Xulosa:** WebView app'ning afzalligi - veb-sayt o'zgarsa, app avtomatik yangilanadi! 
Faqat app o'zi (logo, matnlar, URL) o'zgarganda yangi versiya chiqaring. 🎉

