# Prompt Kaydı

Yapay zekâya verilen prompt'lar ve projeye etkileri burada tutulur.

| No | Tarih | Araç | Prompt özeti | Çıktı | İnceleme / değişiklik |
|---|---|---|---|---|---|
| 1 | 22.12.2026 | Claude | Ders duyurusu ve proje fikri verildi | 4 rol, 17 koleksiyon, 18 ekran içeren kapsam taslağı | Taslak öğrenci tarafından onaylandı |
| 2 | 22.12.2026 | Claude | Onaylanan kapsamın 3 haftaya yayılması istendi | README, 00-project-plan.md, 01-project-overview.md | Öğrenci incelemesi bekleniyor |
| 3 | 22.12.2026 | Claude | Uygulama adının MoodLens olması ve takvimin haftada 2 güne göre düzenlenmesi istendi | Takvim ve kapsam yeniden düzenlendi | 30 Aralık'ta yeni takvimle değiştirildi |
| 4 | 30.12.2026 | Claude | Teslime iki gün kaldığı için projenin iki günde bitirilmesi istendi | 02-07 dokümanları, modül ve prompt dokümanları, uygulama kodu, güvenlik kuralları, birim testleri | Statik analiz hatasız; cihaz ve Firebase testleri bekleniyor |

## Notlar

- 4 numaralı istekte dokümanlar ve kod aynı çalışmada hazırlandı. 01-08 arasındaki prompt dokümanları modüllerin gereksinimlerini tanımlar; aynı çıktıyı modül modül yeniden üretmek ve sonraki değişiklikleri yönetmek için kullanılır.
- Üretim sırasında düzeltilenler: `tflite_flutter` artık geliştirilmediği için `flutter_litert` seçildi; genel istatistik sorgusu ek indeks gerektirmeyecek biçimde değiştirildi.
