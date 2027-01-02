# Prompt 05.4: İşlem kayıtları

- **Gereksinim:** FR-17
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Yönetim işlemlerini listeleyen salt okunur ekranı yaz.

## Ekran ve davranış

- Son 100 işlem yeniden eskiye sıralanır.
- İşlem, etkilenen kullanıcının adı ve zamanı gösterilir.

## Yetkilendirme

- Ekran `audit.read` ister. Düzenleme ve silme yoktur, kural da reddeder.

## Çıktı

- `lib/screens/admin/audit_log_screen.dart`

## Kontrol

- Yapılan rol değişikliği listenin en üstünde görünür.
