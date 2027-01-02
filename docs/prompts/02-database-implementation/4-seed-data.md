# Prompt 02.4: Başlangıç verileri

- **Gereksinim:** FR-16, FR-18
- **Girdi:** 00-common-rules; 1. ve 2. adımın çıktısı, docs/06

## Görev

İlk kurulumda adminin bir kez çalıştıracağı veri yükleme işlemini yaz.

## Veri modeli

- 4 rol (yetkileriyle), 7 duygu türü, 4 egzersiz.

## Backend iletişimi

- Hepsi tek `WriteBatch` ile yazılır; yarım kurulum oluşmaz.

## Ekran ve davranış

- Rol belgesi yoksa ana sayfada admine **Başlangıç verilerini yükle** düğmesi, diğerlerine bilgi metni gösterilir.

## Yetkilendirme

- Başlangıç verilerini yalnızca `admin` rolü yazabilir.

## Çıktı

- `lib/repositories/admin_repository.dart` (seedInitialData)

## Kontrol

- Düğmeye basınca ana sayfada rolün yetkilerine ait menü açılır.
