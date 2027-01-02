# Prompt 04.2: Giriş ve kayıt ekranları

- **Gereksinim:** FR-01, FR-02
- **Girdi:** 00-common-rules; 1. adımın çıktısı, docs/05

## Görev

Giriş ve kayıt ekranlarını yaz.

## Ekran ve davranış

- Giriş: e-posta, şifre, Şifremi unuttum, Hesap oluştur.
- Kayıt: ad, e-posta, şifre, veri kullanım metni, onay kutusu.

## İş kuralları

- Onay verilmeden hesap açılmaz.

## Hata yönetimi ve doğrulama

- E-posta biçimi ve en az 8 karakterli şifre denetlenir.
- Yanlış girişte tek mesaj verilir: E-posta veya şifre hatalı.
- Şifre yenilemede adresin kayıtlı olup olmadığı belli edilmez.

## Çıktı

- `lib/screens/auth/login_screen.dart`
- `lib/screens/auth/register_screen.dart`
- `lib/screens/auth/consent_text.dart`

## Kontrol

- T-01 ve T-02.
