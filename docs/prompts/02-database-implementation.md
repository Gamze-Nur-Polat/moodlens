# Prompt 02: Veri modelleri ve başlangıç verileri

**Gereksinimler:** FR-01 - FR-19
**Girdi dokümanları:** 00-common-rules, 04
**İlgili kod:** `lib/models/`, `AdminRepository.seedInitialData`

## Prompt

### Görev
docs/04 içindeki 16 koleksiyonun Dart modellerini ve ilk kurulum verilerini oluştur.

### Veri modeli
- Modeller: AppUser, AppRole, CounselorProfile, ClientAssignment, AuditLog, EmotionType, EmotionPrediction, MoodEntry, JournalEntry, DailyStat, CareTask, Appointment, SessionNote, Exercise, AppNotification.
- `emotion_types` sırası modelin çıkış sırasıyla aynıdır: angry, disgust, fear, happy, neutral, sad, surprise.

### Ekran ve davranış
- Ana sayfada, rol belgesi yoksa yalnızca admin'e **Başlangıç verilerini yükle** düğmesi gösterilir.

### İş kuralları
- Sahiplik ve oluşturma zamanı alanları sonradan değişmez.
- Listelerde ek okuma yapmamak için kişi adları kopyalanır.

### Backend iletişimi
- Başlangıç verileri tek `WriteBatch` ile yazılır: 4 rol, 7 duygu türü, 4 egzersiz.
- Sorgular bileşik indeks gerektirmez; sıralama istemcide yapılır.

### Yetkilendirme
- Başlangıç verilerini yalnızca `admin` rolü yazabilir.

### Hata yönetimi ve doğrulama
- Bilinmeyen randevu durumu `requested`, eksik `isActive` değeri `false` kabul edilir.
- Henüz yazılmamış sunucu zamanı için geçici olarak cihaz saati kullanılır.

### Diğer modüllerle ilişki
- Bütün modüller bu modelleri kullanır.

### Test senaryoları
- Eksik alanlı belgeyle model oluşturmayı dene.

## Kabul ölçütleri

- Başlangıç verileri yüklendikten sonra dört rol de Roller ekranında görünür.
