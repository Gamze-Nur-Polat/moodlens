# Prompt 11: Danışan takibi

**Gereksinimler:** FR-10, FR-13
**Girdi dokümanları:** 00-common-rules, modules/counselor-tracking
**İlgili kod:** `care_repository.dart`, `screens/counselor/`

## Prompt

### Görev
Danışmanın kendi danışanlarını, paylaşılan kayıtları ve seans notlarını gördüğü ekranları yaz.

### Veri modeli
- `client_assignments`, `session_notes`, `counselor_profiles`

### Ekran ve davranış
- Danışanlarım: arama ve liste.
- Danışan ayrıntısı: Özet, Günlükler, Notlarım sekmeleri.
- Danışman profili: danışman düzenler, danışan okur.

### İş kuralları
- Yalnızca paylaşılan kayıtlar gösterilir ve ekran bunu belirtir.
- Seans notunu yalnızca yazan danışman görür.

### Backend iletişimi
- Sorgular `sharedWith` ve `userId` eşitliğiyle yapılır.

### Yetkilendirme
- `clients.read`, `session_notes.manage`

### Hata yönetimi ve doğrulama
- Boş not kaydedilmez, not en çok 5000 karakterdir.

### Diğer modüllerle ilişki
- Günlük görünümünü ve istatistik bileşenini yeniden kullanır.

### Test senaryoları
- T-07, T-08, R-01

## Kabul ölçütleri

- Danışman, atanmadığı kişiyi hiçbir listede göremez.
