# Prompt 12: Görevler ve egzersizler

**Gereksinimler:** FR-11, FR-18
**Girdi dokümanları:** 00-common-rules, modules/counselor-tracking
**İlgili kod:** `tasks_screen.dart`, `task_edit_screen.dart`, `exercises_screen.dart`

## Prompt

### Görev
Danışmanın görev verdiği, danışanın tamamladığı ve adminin egzersizleri yönettiği ekranları yaz.

### Veri modeli
- `tasks`: title, description, exerciseId, dueDate, isDone
- `exercises`: title, description, minutes

### Ekran ve davranış
- Görevler ekranı iki rolde ortaktır; açık ve tamamlanan olarak ayrılır.
- Danışan göreve dokununca bağlı egzersizin açıklamasını görür.
- Egzersiz listesi ve düzenleme ekranı admin içindir.

### İş kuralları
- Danışman yalnızca kendi danışanına görev verir.
- Danışan yalnızca tamamlanma durumunu değiştirir.

### Backend iletişimi
- Yeni görev danışana bildirim üretir.

### Yetkilendirme
- `tasks.manage`, `tasks.complete`, `exercises.manage`

### Hata yönetimi ve doğrulama
- Danışan ve görev başlığı zorunludur.
- Egzersiz süresi 1 ile 120 dakika arasındadır.

### Diğer modüllerle ilişki
- Bildirim ve Ana sayfa modüllerini besler.

### Test senaryoları
- T-09

## Kabul ölçütleri

- Tamamlanan görev Tamamlanan sekmesine geçer.
