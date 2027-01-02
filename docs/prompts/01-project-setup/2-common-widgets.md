# Prompt 01.2: Ortak bileşenler

- **Gereksinim:** NFR-03, NFR-04, NFR-05
- **Girdi:** 00-common-rules; docs/05, 1. adımın çıktısı

## Görev

Her ekranın kullanacağı durum, yerleşim ve işlem bileşenlerini yaz.

## Ekran ve davranış

- `AsyncView<T>`: yükleniyor, hata (Tekrar dene düğmesiyle) ve boş durumlarını gösterir.
- `PageBody`: içeriği 640 pikselle sınırlar ve ortalar.
- `confirm`: geri alınamayan işlemden önce onay ister.
- `pickDateTime`: bugünden başlayarak bir yıl içinden tarih ve saat seçtirir.

## Hata yönetimi ve doğrulama

- `runAction` hatayı yakalar, 20 saniyede zaman aşımına uğrar, sonucu alt mesajla bildirir ve başarı durumunu `bool` döner.

## Çıktı

- `lib/widgets/common.dart`

## Kontrol

- İnternet kapalıyken işlem yapılınca 20 saniye içinde uyarı çıkar (T-14).
