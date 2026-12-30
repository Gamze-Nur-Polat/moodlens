# Prompt 02: Veritabanı ve güvenlik kuralları

**Girdi dokümanları:** 04, 06

**Çıktı:** `lib/models`, `firestore.rules`, başlangıç verileri

## Prompt

docs/04 içindeki 16 koleksiyon için değişmez Dart modelleri ve Firestore güvenlik kurallarını yaz.

- Varsayılan davranış ret olsun. Her izin; oturum, hesabın açık olması, `roles.permissions` içindeki yetki ve belge sahipliğiyle denetlensin.
- Alan uzunluklarını, yoğunluk aralığını ve geçerli duygu kimliklerini doğrula.
- Sahiplik alanları güncellemede değiştirilemesin.
- Danışan yalnızca atanmış danışmanıyla paylaşabilsin.
- Admin günlükleri ve seans notlarını okuyamasın.
- Admin için rolleri, duygu türlerini ve egzersizleri yükleyen tek işlem hazırla.
- Sorgular bileşik indeks gerektirmesin.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- Kurallar Firebase konsolunda hatasız yayınlanır.
- R-01 ile R-06 arası testler beklenen sonucu verir.
