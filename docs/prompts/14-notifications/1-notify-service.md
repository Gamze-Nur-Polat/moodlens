# Prompt 14.1: Bildirim üretme

- **Gereksinim:** FR-14
- **Girdi:** 00-common-rules; 02-database-implementation/3, 03-security-rules/4

## Görev

Diğer modüllerin çağıracağı ortak `notify` fonksiyonunu yaz.

## Veri modeli

- `notifications`: userId, createdBy, title, body, isRead, createdAt

## İş kuralları

- Metin hassas içerik taşımaz, yalnızca görev başlığı, danışan adı veya randevu durumu yazılır.

## Hata yönetimi ve doğrulama

- Bildirim yazılamazsa asıl işlem geri alınmaz.

## Yetkilendirme

- Danışan ile kendi danışmanı birbirine yazar; kural ayrıca admine izin verir.

## Çıktı

- `lib/repositories/care_repository.dart` (notify)

## Kontrol

- Görev ve randevu işlemleri bu tek fonksiyonu kullanır.
