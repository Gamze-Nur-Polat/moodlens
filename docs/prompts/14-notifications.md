# Prompt 14: Bildirimler

**Gereksinimler:** FR-14
**Girdi dokümanları:** 00-common-rules, modules/notification
**İlgili kod:** `notifications_screen.dart`, `CareRepository.notify`

## Prompt

### Görev
Uygulama içi bildirim listesini ve okunmamış sayacını yaz.

### Veri modeli
- `notifications`: userId, createdBy, title, body, isRead, createdAt

### Ekran ve davranış
- Liste yeniden eskiye sıralanır; okunmamış olan kalın yazılır.
- Dokununca okundu olur, simgeyle silinir.

### İş kuralları
- Bildirim metninde duygu veya günlük içeriği bulunmaz.

### Backend iletişimi
- Bildirim yazılamazsa asıl işlem geri alınmaz.

### Yetkilendirme
- Yalnızca danışan ile kendi danışmanı birbirine bildirim yazabilir; kural ayrıca admine izin verir.

### Hata yönetimi ve doğrulama
- Bildirim yoksa boş durum gösterilir.

### Diğer modüllerle ilişki
- Görev ve Randevu modülleri tarafından üretilir.

### Test senaryoları
- T-09, T-10

## Kabul ölçütleri

- Okunmamış sayısı canlı güncellenir.
