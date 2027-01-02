# Prompt 01.1: İskelet ve tema

- **Gereksinim:** NFR-06
- **Girdi:** 00-common-rules; docs/03, docs/05

## Görev

Yalnızca Android hedefleyen `moodlens` projesinin iskeletini ve temasını oluştur.

## İş kuralları

- Paket adı `com.gamzenurpolat.moodlens`, en düşük Android API 24.
- Klasörler: `core`, `models`, `repositories`, `providers`, `services`, `screens`, `widgets`.

## Ekran ve davranış

- Material 3, ana renk `#2F6F73`, açık ve koyu tema.
- Uygulama dili Türkçedir; tarih ve saat seçiciler de Türkçe görünür.

## Backend iletişimi

- Firebase ayarları `lib/firebase_options.dart` dosyasından okunur.

## Çıktı

- `pubspec.yaml`
- `lib/main.dart`
- `lib/app.dart`
- `lib/core/theme.dart`

## Kontrol

- Sistem teması değişince uygulamanın teması da değişir.
