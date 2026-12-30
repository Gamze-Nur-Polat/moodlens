# Prompt 09: Duygu günlüğü

**Gereksinimler:** FR-06, FR-07, FR-08
**Girdi dokümanları:** 00-common-rules, modules/journal
**İlgili kod:** `mood_repository.dart`, `screens/journal/`

## Prompt

### Görev
Duygu günlüğünün ekleme, okuma, düzenleme, silme, arama, filtreleme ve paylaşma işlemlerini yaz.

### Veri modeli
- `mood_entries`: emotionId, intensity, source, analysisId, sharedWith
- `journal_entries`: moodEntryId, title, content, sharedWith

### Ekran ve davranış
- Liste: arama kutusu, duygu filtresi, paylaşım simgesi.
- Ayrıntı: duygu, yoğunluk, tarih, not, paylaşım durumu.
- Düzenleme: duygu, yoğunluk, başlık, not, paylaşım anahtarı.

### İş kuralları
- Kayıt varsayılan olarak özeldir.
- Danışman atanmamışsa paylaşım anahtarı kapalıdır.
- Danışman değişince eski paylaşımlar kaldırılır.

### Backend iletişimi
- Analiz, duygu kaydı ve günlük tek batch ile yazılır.
- Anonim sayaç ayrı yazılır; hatası kaydı etkilemez.

### Yetkilendirme
- `moods.write`; okuma sahibi ve `sharedWith` alanındaki danışmanla sınırlıdır.

### Hata yönetimi ve doğrulama
- Duygu zorunlu, başlık en çok 120, not en çok 5000 karakterdir.
- Silmeden önce onay istenir.

### Diğer modüllerle ilişki
- Analiz modülünden veri alır; İstatistik ve Danışan takibi modüllerine veri verir.

### Test senaryoları
- T-05, T-06, T-07, T-08

## Kabul ölçütleri

- Türkçe İ/I harfleri aramada doğru eşleşir.
- Paylaşımı kapatılan kayıt danışmanda görünmez.
