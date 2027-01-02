# Prompt 12.3: Görev verme ve düzenleme

- **Gereksinim:** FR-11
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Danışmanın görev eklediği, düzenlediği ve sildiği formu yaz.

## Ekran ve davranış

- Danışan, görev, açıklama, egzersiz, son tarih.
- Danışan ayrıntısından gelindiyse danışan seçili açılır.

## Hata yönetimi ve doğrulama

- Danışan ve görev başlığı zorunludur.
- Danışan atanmamışsa nedeni yazılır; silmeden önce onay istenir.

## Çıktı

- `lib/screens/counselor/task_edit_screen.dart`

## Kontrol

- Başlıksız görev kaydedilmez.
