@echo off
echo Cleaning Flutter project...
flutter clean

echo Clearing Gradle caches...
if exist "%USERPROFILE%\.gradle\caches" (
    rmdir /s /q "%USERPROFILE%\.gradle\caches"
    echo Gradle cache cleared.
) else (
    echo Gradle cache not found.
)

echo Getting Flutter dependencies...
flutter pub get

echo Building project...
flutter build apk --debug

echo Build process completed!
pause
