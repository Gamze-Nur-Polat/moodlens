# Prompt 09.4: Danışmanla paylaşım

- **Gereksinim:** FR-08
- **Girdi:** 00-common-rules; 1. ve 3. adımın çıktısı, docs/modules/counselor-tracking.md

## Görev

Kaydın danışmanla paylaşılmasını ve paylaşımın geri alınmasını yaz.

## İş kuralları

- Paylaşınca `sharedWith` alanına danışmanın kimliği, geri alınca `null` yazılır.
- Danışman değişince eski paylaşımlar kaldırılır.

## Ekran ve davranış

- Danışman atanmamışsa anahtar kapalıdır ve "Henüz danışmanın yok" yazar.
- Atanmışsa kaydı kimin göreceği adıyla belirtilir.

## Yetkilendirme

- Sunucu, `sharedWith` değerinin atanmış danışman olduğunu ayrıca denetler (`validShare`).

## Çıktı

- `lib/repositories/mood_repository.dart` (revokeStaleShares)
- `lib/screens/journal/journal_edit_screen.dart`
- `firestore.rules` (validShare)

## Kontrol

- T-06, T-07 ve T-08.
