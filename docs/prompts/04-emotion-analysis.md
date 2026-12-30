# Prompt 04: Duygu analizi

**Girdi dokümanları:** modules/emotion-analysis

**Çıktı:** `lib/services`, `screens/analysis/`

## Prompt

Fotoğraftan duygu tahminini tamamen cihaz üzerinde yapan servisi ve iki ekranını yaz.

- Yüz bulma için ML Kit, model için `flutter_litert` kullan.
- Kırpma ve 48x48 gri dönüşümü, Firebase veya cihaz gerektirmeyen saf Dart fonksiyonu olsun.
- Etiket sırasını `assets/models/labels.txt` dosyasından oku.
- Güven %50 altındaysa öneri yapma, kullanıcıya sor.
- Sonuç dilini kesinleştirme, teşhis izlenimi verme.
- Geçici fotoğrafı hata olsa bile sil. Kamera kullanmadan devam etme yolu bırak.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- T-03 ve T-04 geçer.
- `prepareFace` birim testleri geçer.
