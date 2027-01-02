# 00 - Proje Takvimi ve Kapsam

Başlangıç: 22 Aralık 2026. Hedef teslim: 31 Aralık 2026.

Takvim 30 Aralık'ta güncellendi. Önceki plan 12 Ocak'a kadar haftada 2 gündü; teslime iki gün kaldığı için iş iki güne sıkıştırıldı.

| Tarih | İş | Çıktı |
|---|---|---|
| 22 Aralık | Kapsam, takvim, depo | README, 00, 01, prompt-log |
| 30 Aralık | Gereksinim, mimari, veritabanı, modül ve prompt dokümanları; kod üretimi; Firebase kurulumu | docs/, lib/, firestore.rules |
| 31 Aralık | Rol testleri, hata düzeltme, doküman ve kod tutarlılık kontrolü | 07-test-plan.md sonuçları, APK |
| 2 Ocak | Promptların modül klasörlerine ve küçük adımlara bölünmesi | docs/prompts/ |

## Kapsam

- 25 ekran (liste: 05-ui-ux-guidelines.md)
- 16 koleksiyon (liste: 04-database-design.md)
- 4 rol (liste: 06-authentication-authorization.md)

## Değişiklik kaydı

| Tarih | Değişiklik | Neden |
|---|---|---|
| 30 Aralık | `permissions` ayrı koleksiyon olmaktan çıktı, `roles.permissions` listesine taşındı | Güvenlik kurallarında daha az okuma |
| 30 Aralık | `tags` kaldırıldı | Duygu filtresi ve metin araması yeterli |
| 30 Aralık | `daily_stats` eklendi | Gözlemcinin kişisel veriye erişmeden istatistik görmesi |
| 30 Aralık | `tflite_flutter` yerine `flutter_litert` seçildi | İlk paket artık geliştirilmiyor |

## Commit kuralları

- Her commit tek bir işi içerir ve yapıldığı gün atılır.
- Mesaj biçimi: `tür: kısa açıklama`. Türler: `docs`, `feat`, `fix`, `test`, `chore`.
- Parola ve gerçek kullanıcı verisi depoya eklenmez.
