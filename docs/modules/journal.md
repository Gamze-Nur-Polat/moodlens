# Modül: Duygu Günlüğü

**Amaç:** Duyguyu, yoğunluğunu ve notu saklamak; isteğe bağlı paylaşmak. Gereksinimler: FR-06, FR-07, FR-08.

**Koleksiyonlar:** `mood_entries`, `journal_entries`, `emotion_types`

## İş kuralları

- Duygu zorunlu, başlık (en çok 120) ve not (en çok 5000 karakter) isteğe bağlıdır.
- Yoğunluk 1 ile 5 arasında tam sayıdır.
- Kayıt varsayılan olarak özeldir.
- Paylaşınca `sharedWith` alanına danışmanın kimliği yazılır, geri alınca `null` olur.
- Danışman değişirse eski paylaşımlar kaldırılır.
- Günlük silinince bağlı duygu kaydı da silinir.
- Arama başlık ve notta yapılır, Türkçe İ/I harflerini doğru karşılaştırır.

## Ekranlar

Duygu günlüğü, Günlük kaydı, Kayıt ekle/düzenle

## Yetki

Yazma `moods.write` ister. Okuma yalnızca sahibine ve `sharedWith` alanındaki danışmana açıktır.

**Testler:** T-05, T-06, T-07, T-08, R-01, R-02
