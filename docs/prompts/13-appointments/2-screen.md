# Prompt 13.2: Randevu ekranı

- **Gereksinim:** FR-12
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

İki rolün ortak kullandığı randevu ekranını yaz.

## Ekran ve davranış

- Düğme: danışanda Randevu iste, danışmanda Randevu oluştur.
- Danışman önce danışan seçer; tarih ve saat Türkçe seçiciyle alınır.
- Menüde yalnızca o durumda geçerli işlemler bulunur.

## Hata yönetimi ve doğrulama

- Geçmiş saat seçilemez.
- Danışman atanmamışsa danışana nedeni söylenir.

## Çıktı

- `lib/screens/home/appointments_screen.dart`

## Kontrol

- Danışman onaylayınca durum "Planlandı" olur (T-10).
