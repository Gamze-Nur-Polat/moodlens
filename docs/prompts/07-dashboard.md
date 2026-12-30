# Prompt 07: Ana sayfa ve menü

**Gereksinimler:** FR-03, FR-14, FR-15
**Girdi dokümanları:** 00-common-rules, 05, 06
**İlgili kod:** `home_shell.dart`, `dashboard_screen.dart`, `profile_screen.dart`

## Prompt

### Görev
Role göre değişen ana sayfayı ve alt menüyü yaz.

### Veri modeli
- `mood_entries`, `appointments`, `tasks`, `notifications` özetleri

### Ekran ve davranış
- Danışan: Duygumu analiz et, Elle kayıt ekle, son 3 duygu.
- Danışan ve danışman: sıradaki randevu, açık görev sayısı.
- Admin: Roller ve yetkiler, İşlem kayıtları.
- Üstte okunmamış bildirim sayısı.

### İş kuralları
- Menü sekmeleri yetkilerden üretilir.
- Sıradaki randevu yalnızca gelecekteki açık randevudur.

### Backend iletişimi
- Özetler mevcut canlı akışlardan hesaplanır, ayrı sorgu eklenmez.

### Yetkilendirme
- Yetkisi olmayan bölüm hiç oluşturulmaz.

### Hata yönetimi ve doğrulama
- Rol belgesi yoksa kullanıcıya kurulumun tamamlanmadığı söylenir.

### Diğer modüllerle ilişki
- Analiz, Günlük, Randevu, Görev ve Bildirim ekranlarına geçiş sağlar.

### Test senaryoları
- T-12, T-13

## Kabul ölçütleri

- Dört rolün menüsü docs/05 içindeki tabloyla aynıdır.
