# Prompt 04.3: Oturum kapısı

- **Gereksinim:** FR-02, FR-03
- **Girdi:** 00-common-rules; 1. ve 2. adımın çıktısı

## Görev

Oturum ve hesap durumuna göre doğru ekranı açan `AuthGate` bileşenini yaz.

## Ekran ve davranış

- Yükleniyor: bekleme göstergesi. Oturum kapalı: Giriş.
- Profil eksik: Kaydı tamamla. Hesap kapalı: bilgilendirme ve çıkış. Açık: ana menü.

## Backend iletişimi

- Oturum ve kullanıcı belgesi canlı izlenir; hesap kapatılınca ekran kendiliğinden değişir.

## İş kuralları

- Oturum uygulama kapanınca da sürer.

## Çıktı

- `lib/app.dart`
- `lib/screens/auth/complete_profile_screen.dart`
- `lib/providers/providers.dart` (oturum)

## Kontrol

- Admin hesabı kapatınca kullanıcı korumalı ekrandan çıkar (T-11).
