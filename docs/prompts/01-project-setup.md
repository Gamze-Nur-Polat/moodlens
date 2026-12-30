# Prompt 01: Proje kurulumu

**Girdi dokümanları:** 02, 03, 05

**Çıktı:** `pubspec.yaml`, `android/`, `lib/core`, `lib/widgets`, `lib/app.dart`

## Prompt

Flutter 3.47 ile yalnızca Android hedefleyen `moodlens` projesini kur. Paket adı `com.gamzenurpolat.moodlens`, en düşük Android API 24.

- Durum yönetimi Riverpod, backend Firebase Auth ve Firestore olsun.
- Bakımı süren ve Android Gradle Plugin 9 ile uyumlu paketleri seç.
- Açık ve koyu temalı Material 3 kur, arayüz dili Türkçe olsun.
- Loading, Error ve Empty durumlarını gösteren tek bir `AsyncView`; işlem sonucunu bildiren ve 20 saniyede zaman aşımına uğrayan tek bir `runAction` yaz.
- Firebase hata kodlarını Türkçe, anlaşılır mesajlara çevir.
- İçeriği geniş ekranda 640 pikselle sınırla.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- `flutter analyze` uyarı vermez.
- Uygulama açılır, oturum kapalıyken Giriş ekranı gelir.
