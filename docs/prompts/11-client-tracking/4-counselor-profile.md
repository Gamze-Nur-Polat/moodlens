# Prompt 11.4: Danışman profili

- **Gereksinim:** FR-10
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Danışmanın düzenlediği, danışanın okuduğu profil ekranını yaz.

## Ekran ve davranış

- Alanlar: unvan, uzmanlık alanı, hakkımda.
- Sahibi düzenler, diğerleri okur.

## Hata yönetimi ve doğrulama

- Unvan en çok 80, uzmanlık 120, hakkımda 1000 karakterdir.
- Profil doldurulmamışsa danışana bilgi verilir.

## Çıktı

- `lib/screens/counselor/counselor_profile_screen.dart`

## Kontrol

- Danışan Profil ekranından danışmanının bilgisini açabilir.
