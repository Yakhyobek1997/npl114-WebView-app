# NPL114 React Native App - Setup Guide

## ✅ Completed
- ✓ React Native project files configured
- ✓ Java (OpenJDK 17) installed and configured
- ✓ JAVA_HOME environment variable set
- ✓ Metro bundler configuration

## 📱 Install Android Development Tools

### Step 1: Install Android Studio

1. **Download Android Studio**
   - Go to: https://developer.android.com/studio
   - Download the latest version
   - Run the installer

2. **During Installation**
   - Choose "Standard" installation type
   - Make sure these components are selected:
     - Android SDK
     - Android SDK Platform
     - Android Virtual Device (AVD)

### Step 2: Configure Android SDK

1. **Open Android Studio**
   - You may need to go through the setup wizard

2. **Install SDK Components**
   - Click on "More Actions" → "SDK Manager" (or go to Settings → Languages & Frameworks → Android SDK)
   
   **In the "SDK Platforms" tab:**
   - ☑ Android 14.0 (API 34) - Select "Show Package Details" and ensure:
     - Android SDK Platform 34
     - Intel x86 Atom_64 System Image (or Google APIs Intel x86 Atom System Image)

   **In the "SDK Tools" tab:**
   - ☑ Android SDK Build-Tools
   - ☑ Android SDK Command-line Tools
   - ☑ Android Emulator
   - ☑ Android SDK Platform-Tools
   - ☑ Intel x86 Emulator Accelerator (HAXM installer) - if you have Intel CPU

3. **Click "Apply" and "OK"** to install the selected components

### Step 3: Set Environment Variables

**After Android Studio installation is complete:**

1. **Open PowerShell as Administrator**

2. **Set ANDROID_HOME** (replace the path if your SDK is in a different location):
   ```powershell
   [System.Environment]::SetEnvironmentVariable('ANDROID_HOME', 'C:\Users\abc\AppData\Local\Android\Sdk', [System.EnvironmentVariableTarget]::User)
   ```

3. **Add Android tools to PATH**:
   ```powershell
   $currentPath = [System.Environment]::GetEnvironmentVariable('Path', [System.EnvironmentVariableTarget]::User)
   $androidPaths = ';C:\Users\abc\AppData\Local\Android\Sdk\platform-tools;C:\Users\abc\AppData\Local\Android\Sdk\emulator;C:\Users\abc\AppData\Local\Android\Sdk\tools;C:\Users\abc\AppData\Local\Android\Sdk\tools\bin'
   [System.Environment]::SetEnvironmentVariable('Path', $currentPath + $androidPaths, [System.EnvironmentVariableTarget]::User)
   ```

4. **Verify the installation** (open a NEW PowerShell window):
   ```powershell
   echo $env:ANDROID_HOME
   adb --version
   ```

### Step 4: Create an Android Virtual Device (Emulator)

1. **In Android Studio:**
   - Go to **Tools → Device Manager** (or **AVD Manager**)
   - Click **Create Device**

2. **Select Hardware:**
   - Choose **Pixel 5** or any phone you prefer
   - Click **Next**

3. **Select System Image:**
   - Download **Android 14.0 (UpsideDownCake)** - API Level 34
   - Select the downloaded image
   - Click **Next**

4. **Verify Configuration:**
   - Give your AVD a name (e.g., "Pixel_5_API_34")
   - Click **Finish**

### Step 5: Run Your App

1. **Open a NEW PowerShell terminal** (to load updated environment variables)

2. **Navigate to project directory:**
   ```powershell
   cd C:\Users\abc\OneDrive\Desktop\Npl114
   ```

3. **Start Metro bundler:**
   ```powershell
   npm start
   ```

4. **In a NEW terminal window**, run the Android app:
   ```powershell
   cd C:\Users\abc\OneDrive\Desktop\Npl114
   npm run android
   ```

The app will automatically:
- Launch the Android emulator (if not already running)
- Build and install the app
- Open https://www.npl114.com in a WebView

## 🔧 Alternative: Build APK for Physical Device

If you want to test on a physical Android device:

1. **Enable Developer Mode on your Android phone:**
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times

2. **Enable USB Debugging:**
   - Go to Settings → Developer Options
   - Turn on "USB Debugging"

3. **Connect your phone via USB**

4. **Trust the computer** (prompt will appear on phone)

5. **Verify connection:**
   ```powershell
   adb devices
   ```

6. **Run the app:**
   ```powershell
   npm run android
   ```

## 📝 Troubleshooting

### "adb not found"
- Make sure ANDROID_HOME is set correctly
- Close and reopen your terminal
- Verify PATH includes `%ANDROID_HOME%\platform-tools`

### "Gradle build failed"
- Make sure JAVA_HOME is set: `C:\Program Files\Microsoft\jdk-17.0.16.8-hotspot`
- Close and reopen your terminal

### "No emulators found"
- Create an AVD in Android Studio (see Step 4)
- Or connect a physical Android device

### Metro bundler port conflict
```powershell
npx react-native start --reset-cache --port 8082
npm run android -- --port 8082
```

## 🎯 Quick Environment Check

Run this to verify your setup:

```powershell
Write-Host "=== Environment Check ===" -ForegroundColor Cyan
Write-Host "Node: $(node --version)"
Write-Host "npm: $(npm --version)"
Write-Host "Java: $(java -version 2>&1 | Select-String 'openjdk')"
Write-Host "JAVA_HOME: $env:JAVA_HOME"
Write-Host "ANDROID_HOME: $env:ANDROID_HOME"
Write-Host "`nAndroid Tools:"
if (Get-Command adb -ErrorAction SilentlyContinue) {
    Write-Host "✓ adb found" -ForegroundColor Green
} else {
    Write-Host "✗ adb not found" -ForegroundColor Red
}
```

## 📱 Your App Details

- **App Name:** NPL114
- **Package ID:** com.npl114app
- **Website:** https://www.npl114.com
- **Platform:** Android (WebView-based)
- **React Native Version:** 0.73.0

---

Need help? Check the React Native documentation: https://reactnative.dev/docs/environment-setup

