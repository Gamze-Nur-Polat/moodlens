# Prompt 03: Firestore güvenlik kuralları

**Gereksinimler:** NFR-02, FR-03, FR-08, FR-10, FR-16, FR-17
**Girdi dokümanları:** 00-common-rules, 04, 06
**İlgili kod:** `firestore.rules`

## Prompt

### Görev
16 koleksiyonun okuma ve yazma izinlerini sunucu tarafında uygulayan `firestore.rules` dosyasını yaz.

### Veri modeli
- Yetkiler `users.roleId → roles.permissions` yolundan okunur.

### Ekran ve davranış
- Bu adımda ekran yoktur.

### İş kuralları
- Tanımlanmayan her erişim reddedilir.
- Danışan yalnızca atanmış danışmanıyla paylaşabilir.
- Danışman yalnızca `sharedWith` alanı kendisi olan kayıtları okur.
- Admin günlükleri ve seans notlarını okuyamaz.
- Onay ve denetim kayıtları değiştirilemez.

### Backend iletişimi
- Ortak denetimler `active()`, `can()`, `isCounselorOf()` ve `isMyCounselor()` fonksiyonlarında toplanır.

### Yetkilendirme
- Yeni hesap yalnızca `client` rolüyle açılır.
- Admin kendi rolünü değiştiremez; admin olmayan biri admin atayamaz.
- `daily_stats` her yazmada en fazla 1 artabilir.

### Hata yönetimi ve doğrulama
- Metin uzunluğu, yoğunluk aralığı (1-5) ve duygu kimliği kuralda doğrulanır.

### Diğer modüllerle ilişki
- Bütün repository sınıfları bu kurallara bağlıdır.

### Test senaryoları
- R-01 ile R-06 arası (docs/07).

## Kabul ölçütleri

- Kurallar Firebase konsolunda hatasız yayınlanır.
- Danışman paylaşılmamış kaydı göremez.
