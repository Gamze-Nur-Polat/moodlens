# Prompt 01.3: Hata, doğrulama ve biçim yardımcıları

- **Gereksinim:** NFR-05, NFR-06
- **Girdi:** 00-common-rules; 00-common-rules

## Görev

Arayüzden bağımsız yardımcı fonksiyonları saf Dart olarak yaz.

## İş kuralları

- `normalizeForSearch` önce İ ve I harflerini Türkçeye göre küçültür.
- `dayKey` tarihi sıfır dolgulu `2026-12-30` biçiminde üretir.

## Hata yönetimi ve doğrulama

- `Validators`: zorunlu alan, e-posta biçimi, en az 8 karakterli şifre.
- `friendlyError` Firebase hata kodunu Türkçe mesaja çevirir; bilinmeyen kod parantez içinde gösterilir.

## Çıktı

- `lib/core/errors.dart`
- `lib/core/validators.dart`
- `lib/core/formatters.dart`

## Kontrol

- Üç dosyanın fonksiyonları cihaz olmadan birim testiyle denenebilir.
