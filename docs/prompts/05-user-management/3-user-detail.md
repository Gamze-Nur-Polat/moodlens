# Prompt 05.3: Kullanıcı ayrıntısı

- **Gereksinim:** FR-15
- **Girdi:** 00-common-rules; 1. ve 2. adımın çıktısı

## Görev

Rol, danışman ve hesap durumunun değiştirildiği ekranı yaz.

## Ekran ve davranış

- Rol listesi, danışan için danışman listesi, hesap açık anahtarı.

## İş kuralları

- Danışman listesinde yalnızca açık hesaplı danışmanlar bulunur.
- Admin kendi rolünü ve durumunu değiştiremez; alanlar kilitlenir ve nedeni yazılır.

## Hata yönetimi ve doğrulama

- İşlem başarısızsa ekran eski değeri korur ve neden gösterilir.

## Çıktı

- `lib/screens/admin/user_detail_screen.dart`

## Kontrol

- T-11 ve T-12.
