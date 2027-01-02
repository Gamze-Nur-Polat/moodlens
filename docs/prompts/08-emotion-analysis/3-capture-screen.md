# Prompt 08.3: Fotoğraf alma ekranı

- **Gereksinim:** FR-04, FR-06, NFR-01
- **Girdi:** 00-common-rules; 2. adımın çıktısı

## Görev

Fotoğrafın çekildiği veya seçildiği ekranı yaz.

## Ekran ve davranış

- Fotoğraf çek (ön kamera), Galeriden seç, Kamera kullanmadan seç.
- Analiz sürerken düğmelerin yerine bekleme göstergesi çıkar.

## İş kuralları

- Fotoğraf en fazla 1024 piksel alınır.
- Geçici kopya, hata olsa bile silinir; galerideki asıl fotoğrafa dokunulmaz.

## Yetkilendirme

- Ekrana yalnızca `moods.write` yetkisi olan ulaşır.

## Hata yönetimi ve doğrulama

- Kullanıcı kameradan vazgeçerse ekran değişmez.

## Çıktı

- `lib/screens/analysis/camera_analysis_screen.dart`

## Kontrol

- Hatalı fotoğraftan sonra yeniden denemek mümkündür.
