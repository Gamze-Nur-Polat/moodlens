# Prompt Kaydı

Geliştirme sırasında yapay zekâya (Claude) verilen istekler ve projeye etkileri. Tırnak içindekiler verilen ifadenin kendisidir, diğerleri özettir.

| No | Tarih | İstek | Çıktı ve etkisi | İnceleme |
|---|---|---|---|---|
| 1 | 22.12.2026 | Ders duyurusu ve proje fikri: "yüz ifadelerinden duygu analizi yapan, kişisel duygu günlüğü ve danışman takibi sunan mobil iyi oluş uygulaması" | 4 rol, 17 koleksiyon ve 18 ekranlık kapsam taslağı | Taslak onaylandı |
| 2 | 22.12.2026 | "bu taslağı onaylıyorum", 3 haftaya yayılması istendi | README, 00 ve 01 dokümanları | Yükleme öğrenci tarafından yapıldı |
| 3 | 22.12.2026 | Eğitilmiş duygu modelinin mobil uygulamada kullanılması istendi | Model TFLite'a çevrildi, 86 MB'tan 7,3 MB'a indi | 28 örnek görüntüde özgün modelle aynı sonuç |
| 4 | 22.12.2026 | "doğruluk oranını yükseltmek gerekli mi" | Mevcut modelle devam ve kullanıcı düzeltmesini zorunlu adım yapma kararı | Karar modules/emotion-analysis içine yazıldı |
| 5 | 22.12.2026 | "uygulamanın adı moodlens olsun", haftada 2 gün çalışılacağı belirtildi | Ad ve takvim değişti | Takvim 30 Aralık'ta yeniden değişti |
| 6 | 30.12.2026 | "proje için 2 günüm kaldı" | 02-07 ve modül dokümanları, uygulama kodu, güvenlik kuralları, birim testleri | Statik analiz hatasız |
| 7 | 30.12.2026 | Firebase kurulumu tamamlandı, bağlantının yapılması istendi | `firebase_options.dart` dolduruldu | Uygulama emülatörde açıldı, kayıt çalıştı |
| 8 | 30.12.2026 | Deneme hesaplarının rollerinin düzeltilmesi istendi | Roller ve danışman ataması uygulamanın admin ekranından düzeltildi | Dört rol de doğrulandı |
| 9 | 30.12.2026 | Rol bazlı testlerin yapılması istendi | Sonuçlar 07-test-plan.md dosyasına yazıldı | Testler öğrenciyle birlikte yapıldı |
| 10 | 30.12.2026 | "promptlar gözüme az göründü neden" | 8 prompt dokümanı 15 modül prompt'una, ortak kurallara ve değişiklik şablonuna genişletildi | Öğrenci incelemesi bekleniyor |
| 11 | 31.12.2026 | "uygulama çok yavaş çalışıyor bunun bir çözümü yok mu" | Açılmış sekmeler bellekte tutuldu, sekme değiştirince veri yeniden yüklenmiyor | Statik analiz ve birim testleri geçti; emülatör belleği de artırıldı, öğrenci hızlandığını doğruladı |
| 12 | 02.01.2027 | "hocamızın önerisi promptların bölünerek klasörde tutulması" | 15 modül prompt'u 15 klasöre ve 50 adım prompt'una bölündü, 02 içindeki izlenebilirlik tablosu adımlara bağlandı | Bütün gereksinimlerin ve kod dosyalarının bir adıma bağlı olduğu denetlendi; öğrenci incelemesi bekleniyor |

## Notlar

- 6 numaralı istekte dokümanlar ve kod aynı çalışmada üretildi. 01-15 arasındaki prompt dokümanları kod çalıştıktan sonra ayrıntılandırıldı; modülleri aynı kurallarla yeniden üretmek ve sonraki değişiklikleri yönetmek için kullanılır.
- 12 numaralı istekteki bölme, kod tamamlandıktan sonra yapıldı. Adımlar çalışan koda göre yazıldı; kod bu adımlarla baştan üretilmedi.
- Üretim sırasında düzeltilenler: `tflite_flutter` artık geliştirilmediği için `flutter_litert` seçildi; genel istatistik sorgusu ek indeks gerektirmeyecek biçimde değiştirildi.
