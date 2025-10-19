# NPL114 App - Logo O'rnatish Qo'llanmasi

## 🎨 Logo Tayyorlash

### Variant 1: Avtomatik Generator (Tavsiya etiladi)
1. [Android Asset Studio](https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html) saytiga kiring
2. Logongizni yuklang (PNG yoki JPG)
3. Ranglar va stilni sozlang
4. **Download** tugmasini bosing
5. ZIP faylni yuklab oling va ochib olging

### Variant 2: Qo'lda tayyorlash
Photoshop yoki boshqa dasturda quyidagi o'lchamlarda yarating:
- **mdpi**: 48×48 px → `ic_launcher.png`
- **hdpi**: 72×72 px → `ic_launcher.png`
- **xhdpi**: 96×96 px → `ic_launcher.png`
- **xxhdpi**: 144×144 px → `ic_launcher.png`
- **xxxhdpi**: 192×192 px → `ic_launcher.png`

## 📂 Fayllarni Joylashtirish

### Loyihangizda quyidagi papkalarni oching:

```
C:\Users\abc\OneDrive\Desktop\Npl114\android\app\src\main\res\
```

### Har bir papkaga mos o'lchamdagi rasmni qo'ying:

```
mipmap-mdpi/
  ├─ ic_launcher.png (48×48)
  └─ ic_launcher_round.png (48×48)

mipmap-hdpi/
  ├─ ic_launcher.png (72×72)
  └─ ic_launcher_round.png (72×72)

mipmap-xhdpi/
  ├─ ic_launcher.png (96×96)
  └─ ic_launcher_round.png (96×96)

mipmap-xxhdpi/
  ├─ ic_launcher.png (144×144)
  └─ ic_launcher_round.png (144×144)

mipmap-xxxhdpi/
  ├─ ic_launcher.png (192×192)
  └─ ic_launcher_round.png (192×192)
```

## 🔨 Dasturni Qayta Qurish

Logo o'zgargandan keyin dasturni qayta quring:

```powershell
# 1. Eski dasturni o'chiring
adb uninstall com.npl114app

# 2. Build cache'ni tozalang
cd android
.\gradlew clean
cd ..

# 3. Yangi dasturni quring va o'rnating
npm run android
```

## ✅ Natijani Tekshirish

Emulator yoki telefoningizda:
1. App drawerda (barcha ilovalar ro'yxatida) yangi logoni ko'rasiz
2. Home screen'da yangi logo ko'rinadi

## 🎨 Qo'shimcha: Adaptive Icon (Android 8.0+)

Zamonaviy Android versiyalari uchun adaptive icon qo'shish:

`android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml` fayli allaqachon mavjud.

Agar logo fonini o'zgartirmoqchi bo'lsangiz:
`android/app/src/main/res/values/colors.xml` faylida:

```xml
<color name="ic_launcher_background">#4CAF50</color>
```

Rangni o'zgartiring (masalan: `#FF5722`)

## 🚀 Tayyor!

Yangi logoli dastur tayyor! Darslarni muvaffaqiyatli o'rnatilgan! 🎉

