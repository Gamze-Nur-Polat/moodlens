# Prompt 07.2: Ana sayfa

- **Gereksinim:** FR-04, FR-06, FR-12, FR-14
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Role göre değişen ana sayfayı yaz.

## Ekran ve davranış

- Danışan: Duygumu analiz et, Elle kayıt ekle, son 3 duygu.
- Danışan ve danışman: sıradaki randevu, açık görev sayısı.
- Admin: Roller ve yetkiler, İşlem kayıtları.
- Üstte okunmamış bildirim sayısı.

## İş kuralları

- Sıradaki randevu yalnızca gelecekteki açık randevudur.

## Backend iletişimi

- Özetler mevcut canlı akışlardan hesaplanır, ayrı sorgu eklenmez.

## Çıktı

- `lib/screens/home/dashboard_screen.dart`

## Kontrol

- Geçmiş randevu sıradaki randevu olarak görünmez.
