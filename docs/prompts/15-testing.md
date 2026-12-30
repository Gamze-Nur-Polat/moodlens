# Prompt 15: Test

**Gereksinimler:** FR-01 - FR-19
**Girdi dokümanları:** 00-common-rules, 02, 07
**İlgili kod:** `test/logic_test.dart`, `docs/07-test-plan.md`

## Prompt

### Görev
Birim testlerini yaz ve elle test planını hazırla.

### Veri modeli
- Testlerde gerçek kullanıcı verisi kullanılmaz.

### Ekran ve davranış
- Her rol ayrı deneme hesabıyla denenir.

### İş kuralları
- Yapılmamış test geçti olarak işaretlenmez.
- Kalan testin nedeni ve düzeltmesi yazılır.

### Backend iletişimi
- Birim testleri Firebase veya internet gerektirmez.

### Yetkilendirme
- Her rol için en az bir izin verilen ve bir reddedilen işlem denenir.

### Hata yönetimi ve doğrulama
- Yanlış şifre, bağlantı yokluğu ve yüz bulunamaması senaryoları denenir.

### Diğer modüllerle ilişki
- Her test senaryosu 02 içindeki bir gereksinime bağlanır.

### Test senaryoları
- Doğrulama, Türkçe arama, gün anahtarı, tahmin eşiği, sayımlar, rol yetkileri, yüz ön işleme.

## Kabul ölçütleri

- `flutter analyze` ve `flutter test` hatasız biter.
- docs/07 içindeki her satırın sonucu yazılıdır.
