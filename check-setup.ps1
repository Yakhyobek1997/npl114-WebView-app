# NPL114 React Native Environment Checker
# Run this script to verify your development environment setup

Write-Host "`n=== NPL114 React Native Environment Check ===" -ForegroundColor Cyan
Write-Host "Date: $(Get-Date)`n" -ForegroundColor Gray

# Check Node.js
Write-Host "Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js installed: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js not found" -ForegroundColor Red
}

# Check npm
Write-Host "`nChecking npm..." -ForegroundColor Yellow
try {
    $npmVersion = npm --version
    Write-Host "✓ npm installed: v$npmVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ npm not found" -ForegroundColor Red
}

# Check Java
Write-Host "`nChecking Java..." -ForegroundColor Yellow
try {
    $javaVersion = java -version 2>&1 | Select-String "openjdk version" | Select-Object -First 1
    Write-Host "✓ Java installed: $javaVersion" -ForegroundColor Green
    
    if ($env:JAVA_HOME) {
        Write-Host "✓ JAVA_HOME set to: $env:JAVA_HOME" -ForegroundColor Green
    } else {
        Write-Host "✗ JAVA_HOME not set" -ForegroundColor Red
        Write-Host "  Run this command:" -ForegroundColor Yellow
        Write-Host "  [System.Environment]::SetEnvironmentVariable('JAVA_HOME', 'C:\Program Files\Microsoft\jdk-17.0.16.8-hotspot', [System.EnvironmentVariableTarget]::User)" -ForegroundColor Cyan
    }
} catch {
    Write-Host "✗ Java not found" -ForegroundColor Red
    Write-Host "  Install Java 17 from: https://learn.microsoft.com/en-us/java/openjdk/download" -ForegroundColor Yellow
}

# Check Android SDK
Write-Host "`nChecking Android SDK..." -ForegroundColor Yellow
if ($env:ANDROID_HOME) {
    Write-Host "✓ ANDROID_HOME set to: $env:ANDROID_HOME" -ForegroundColor Green
    
    if (Test-Path $env:ANDROID_HOME) {
        Write-Host "✓ Android SDK directory exists" -ForegroundColor Green
    } else {
        Write-Host "✗ Android SDK directory not found at: $env:ANDROID_HOME" -ForegroundColor Red
    }
} else {
    Write-Host "✗ ANDROID_HOME not set" -ForegroundColor Red
    Write-Host "  Install Android Studio from: https://developer.android.com/studio" -ForegroundColor Yellow
    Write-Host "  Then run this command:" -ForegroundColor Yellow
    Write-Host "  [System.Environment]::SetEnvironmentVariable('ANDROID_HOME', 'C:\Users\$env:USERNAME\AppData\Local\Android\Sdk', [System.EnvironmentVariableTarget]::User)" -ForegroundColor Cyan
}

# Check adb (Android Debug Bridge)
Write-Host "`nChecking Android tools..." -ForegroundColor Yellow
try {
    $adbVersion = adb --version 2>&1 | Select-String "Android Debug Bridge version" | Select-Object -First 1
    Write-Host "✓ adb installed: $adbVersion" -ForegroundColor Green
    
    # List connected devices
    Write-Host "`n  Connected devices:" -ForegroundColor Gray
    $devices = adb devices 2>&1 | Select-Object -Skip 1
    if ($devices) {
        $devices | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }
    } else {
        Write-Host "    No devices connected" -ForegroundColor Gray
    }
} catch {
    Write-Host "✗ adb not found" -ForegroundColor Red
    Write-Host "  Make sure Android SDK is installed and added to PATH" -ForegroundColor Yellow
}

# Check for emulators
Write-Host "`nChecking Android emulators..." -ForegroundColor Yellow
try {
    $emulatorPath = "$env:ANDROID_HOME\emulator\emulator.exe"
    if (Test-Path $emulatorPath) {
        $emulators = & $emulatorPath -list-avds 2>&1
        if ($emulators) {
            Write-Host "✓ Emulators found:" -ForegroundColor Green
            $emulators | ForEach-Object { Write-Host "  - $_" -ForegroundColor Cyan }
        } else {
            Write-Host "✗ No emulators configured" -ForegroundColor Red
            Write-Host "  Create an emulator in Android Studio (Tools → Device Manager)" -ForegroundColor Yellow
        }
    } else {
        Write-Host "✗ Emulator tool not found" -ForegroundColor Red
    }
} catch {
    Write-Host "✗ Could not check for emulators" -ForegroundColor Red
}

# Check React Native CLI
Write-Host "`nChecking React Native..." -ForegroundColor Yellow
try {
    $rnVersion = npx react-native --version 2>&1 | Select-String "react-native:"
    Write-Host "✓ React Native available: $rnVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ React Native CLI not available" -ForegroundColor Red
}

# Summary
Write-Host "`n=== Summary ===" -ForegroundColor Cyan
$allGood = $true

if (-not (Get-Command node -ErrorAction SilentlyContinue)) { $allGood = $false }
if (-not (Get-Command java -ErrorAction SilentlyContinue)) { $allGood = $false }
if (-not $env:JAVA_HOME) { $allGood = $false }
if (-not $env:ANDROID_HOME) { $allGood = $false }
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) { $allGood = $false }

if ($allGood) {
    Write-Host "✓ Your environment is ready for React Native development!" -ForegroundColor Green
    Write-Host "`nTo run your app:" -ForegroundColor Cyan
    Write-Host "  1. npm start" -ForegroundColor White
    Write-Host "  2. (in new terminal) npm run android" -ForegroundColor White
} else {
    Write-Host "⚠ Some components are missing. Please follow SETUP_GUIDE.md" -ForegroundColor Yellow
}

Write-Host "`n" -ForegroundColor White


