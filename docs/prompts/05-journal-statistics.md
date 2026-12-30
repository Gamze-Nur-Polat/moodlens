# Prompt 05: Günlük ve istatistikler

**Girdi dokümanları:** modules/journal, modules/statistics

**Çıktı:** `mood_repository.dart`, `screens/journal/`, `global_stats_screen.dart`

## Prompt

Duygu günlüğünün ekleme, okuma, düzenleme, silme, arama ve filtreleme işlemlerini ve istatistikleri yaz.

- Analiz, duygu kaydı ve günlüğü tek batch ile yaz.
- Kayıt varsayılan olarak özel olsun; paylaşım danışman atanmışsa açılabilsin.
- Danışman değişince eski paylaşımları kaldır.
- Anonim günlük sayacı ayrı yaz; hata verirse kullanıcı kaydını etkilemesin.
- Grafik için ek paket kullanma; duyguyu renk, emoji ve adla birlikte göster.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- T-05 ile T-08 arası geçer.
- Sayım birim testleri geçer.
