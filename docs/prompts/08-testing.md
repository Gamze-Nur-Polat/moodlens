# Prompt 08: Test

**Girdi dokümanları:** 02, 07

**Çıktı:** `test/logic_test.dart`, doldurulmuş 07-test-plan.md

## Prompt

Firebase ve cihaz gerektirmeyen iş mantığı için birim testleri yaz: doğrulama, Türkçe arama, gün anahtarı, tahmin eşiği, sayımlar, rol yetkileri ve yüz ön işleme.

- Sınırı aşan yüz kutusunu da dene.
- Cihaz veya Firebase gerektiren davranışları docs/07 içindeki elle test listesine ekle.
- Yapılmamış testi geçti olarak işaretleme.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- `flutter analyze` ve `flutter test` hatasız biter.
- Test planındaki her satırın sonucu yazılıdır.
