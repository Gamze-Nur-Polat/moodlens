# Prompt 10.2: Kişisel istatistik

- **Gereksinim:** FR-09
- **Girdi:** 00-common-rules; 02-database-implementation/2

## Görev

Danışanın kendi duygu dağılımını gördüğü ekranı yaz.

## Ekran ve davranış

- 7, 30 ve 90 gün seçimi.
- Kayıt sayısı, ortalama yoğunluk, duygu dağılımı.
- Çubuklarda renk, emoji ve ad birlikte gösterilir; anlam yalnızca renge bırakılmaz.

## İş kuralları

- Grafik için ek paket kullanılmaz (`EmotionBars`).

## Hata yönetimi ve doğrulama

- Dönemde kayıt yoksa boş durum gösterilir.

## Çıktı

- `lib/screens/journal/stats_screen.dart`
- `lib/widgets/common.dart` (EmotionBars)

## Kontrol

- `countEmotions` birim testinden geçer.
