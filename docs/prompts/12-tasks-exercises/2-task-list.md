# Prompt 12.2: Görev listesi

- **Gereksinim:** FR-11
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

İki rolün ortak kullandığı görev ekranını yaz.

## Ekran ve davranış

- Açık ve Tamamlanan bölümleri.
- Danışan: onay kutusu ve bağlı egzersizin açıklaması. Danışman: danışan adı ve düzenleme.

## İş kuralları

- Davranış role değil `tasks.manage` yetkisine göre değişir.
- Danışan yalnızca tamamlanma durumunu değiştirir.

## Çıktı

- `lib/screens/home/tasks_screen.dart`

## Kontrol

- İşaretlenen görev Tamamlanan bölümüne geçer (T-09).
