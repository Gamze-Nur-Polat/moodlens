# Prompt 10: İstatistik ve raporlama

**Gereksinimler:** FR-09, FR-19
**Girdi dokümanları:** 00-common-rules, modules/statistics
**İlgili kod:** `stats_screen.dart`, `global_stats_screen.dart`

## Prompt

### Görev
Kişisel ve anonim duygu dağılımı ekranlarını yaz.

### Veri modeli
- Kişisel: `mood_entries`
- Genel: `daily_stats` (total, counts)

### Ekran ve davranış
- İstatistiklerim: 7, 30 ve 90 gün seçimi, kayıt sayısı, ortalama yoğunluk, dağılım.
- Genel istatistikler: son 30 günün toplamı ve günlük kayıt sayıları.

### İş kuralları
- Genel ekranda hiçbir kişi bilgisi bulunmaz.
- Silinen veya düzeltilen kaydın sayaçtan düşülmediği ekranda belirtilir.

### Backend iletişimi
- Sayaç `FieldValue.increment` ile artırılır.
- Son 30 gün belge kimliğiyle sorgulanır, ek indeks gerekmez.

### Yetkilendirme
- Genel ekran `stats.global.read` ister.

### Hata yönetimi ve doğrulama
- Dönemde kayıt yoksa boş durum gösterilir.

### Diğer modüllerle ilişki
- Günlük modülünün yazdığı veriyi okur.

### Test senaryoları
- T-13, R-04, R-05
- Sayım ve birleştirme için birim testi.

## Kabul ölçütleri

- Grafik için ek paket kullanılmaz; duygu renk, emoji ve adla birlikte gösterilir.
