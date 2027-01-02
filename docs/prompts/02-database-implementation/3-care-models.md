# Prompt 02.3: Takip modelleri

- **Gereksinim:** FR-11 - FR-14, FR-18
- **Girdi:** 00-common-rules; docs/04, takip koleksiyonları

## Görev

Görev, randevu, seans notu, egzersiz ve bildirim modellerini yaz.

## Veri modeli

- `CareTask`, `Appointment`, `SessionNote`, `Exercise`, `AppNotification`.
- `AppointmentStatus`: requested, planned, done, cancelled; her değerin Türkçe etiketi vardır.
- Listede ek okuma yapmamak için danışan ve danışman adı kopyalanır.

## Hata yönetimi ve doğrulama

- Bilinmeyen randevu durumu `requested` kabul edilir.
- Henüz yazılmamış sunucu zamanı için geçici olarak cihaz saati kullanılır.

## Çıktı

- `lib/models/care_models.dart`

## Kontrol

- Bilinmeyen durum metni hata üretmez.
