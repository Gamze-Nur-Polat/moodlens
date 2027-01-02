# Prompt 14.2: Bildirim listesi ve sayaç

- **Gereksinim:** FR-14
- **Girdi:** 00-common-rules; 1. adımın çıktısı

## Görev

Bildirim listesini ve ana sayfadaki okunmamış sayısını yaz.

## Ekran ve davranış

- Liste yeniden eskiye sıralanır, okunmamış olan kalın yazılır.
- Dokununca okundu olur, simgeyle silinir.
- Zil simgesinde okunmamış sayısı görünür.

## Hata yönetimi ve doğrulama

- Bildirim yoksa boş durum gösterilir.

## Çıktı

- `lib/screens/home/notifications_screen.dart`
- `lib/screens/home/dashboard_screen.dart` (zil simgesi)

## Kontrol

- Bildirim okununca sayı 1 azalır.
