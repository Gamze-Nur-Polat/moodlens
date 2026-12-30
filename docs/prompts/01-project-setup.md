# Prompt 01: Proje kurulumu

**Gereksinimler:** NFR-03, NFR-04, NFR-05, NFR-06
**Girdi dokümanları:** 00-common-rules, 02, 03, 05
**İlgili kod:** `pubspec.yaml`, `android/`, `lib/core/`, `lib/widgets/common.dart`, `lib/app.dart`

## Prompt

### Görev
Yalnızca Android hedefleyen `moodlens` projesinin iskeletini, temasını ve ortak bileşenlerini oluştur.

### Veri modeli
- Bu adımda koleksiyon oluşturulmaz.

### Ekran ve davranış
- Material 3, ana renk `#2F6F73`, açık ve koyu tema.
- `PageBody` içeriği 640 pikselle sınırlar ve ortalar.
- `AsyncView` yükleniyor, hata ve boş durumlarını tek biçimde gösterir.

### İş kuralları
- Paket adı `com.gamzenurpolat.moodlens`, en düşük Android API 24.
- Uygulama dili Türkçedir; tarih ve saat seçiciler de Türkçe görünür.

### Backend iletişimi
- Firebase ayarları `lib/firebase_options.dart` dosyasından okunur.

### Yetkilendirme
- Bu adımda yetki denetimi yoktur.

### Hata yönetimi ve doğrulama
- `runAction` hatayı yakalar, 20 saniyede zaman aşımına uğrar ve sonucu alt mesajla bildirir.
- Firebase hata kodları Türkçe mesaja çevrilir; bilinmeyen kod parantez içinde gösterilir.

### Diğer modüllerle ilişki
- Bütün modüller buradaki bileşenleri kullanır.

### Test senaryoları
- Tarih, arama ve doğrulama fonksiyonları için birim testi yaz.

## Kabul ölçütleri

- `flutter analyze` hatasızdır.
- Oturum kapalıyken uygulama Giriş ekranıyla açılır.
