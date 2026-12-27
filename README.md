# Tarih Kâşifi

VS Code'da bu klasörü açın (Flutter eklentisi kurulu olmalı), terminalde:

    flutter create . --platforms=android,ios,web
    flutter pub get
    flutter test
    flutter run -d chrome

GitHub: `main` dalına gönderin, Settings > Pages > Source: GitHub Actions seçin.

Android'de yayınlamadan önce `android/app/src/main/AndroidManifest.xml` içine INTERNET iznini ekleyin:

    <uses-permission android:name="android.permission.INTERNET"/>


Canlı sürüm: https://electus41.github.io/tarih_kasifi/
