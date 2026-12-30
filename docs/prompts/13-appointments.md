# Prompt 13: Randevular

**Gereksinimler:** FR-12
**Girdi dokümanları:** 00-common-rules, modules/counselor-tracking
**İlgili kod:** `appointments_screen.dart`, `care_repository.dart`

## Prompt

### Görev
Danışanın istediği, danışmanın yönettiği randevu akışını yaz.

### Veri modeli
- `appointments`: startsAt, status, note, clientId, counselorId

### Ekran ve davranış
- Tek ekran iki rolde kullanılır; düğme ve menü yetkiye göre değişir.
- Tarih ve saat Türkçe seçiciyle alınır.

### İş kuralları
- Durum geçişleri modül dokümanındaki şemaya uyar.
- Danışan yalnızca iptal edebilir.
- Geçmiş saat seçilemez.

### Backend iletişimi
- Durum değişikliği karşı tarafa bildirim üretir.

### Yetkilendirme
- `appointments.request`, `appointments.manage`

### Hata yönetimi ve doğrulama
- Danışman atanmamışsa danışana nedeni söylenir.

### Diğer modüllerle ilişki
- Ana sayfadaki sıradaki randevuyu ve bildirimleri besler.

### Test senaryoları
- T-10

## Kabul ölçütleri

- Danışan isteği `requested`, danışmanın oluşturduğu randevu `planned` başlar.
