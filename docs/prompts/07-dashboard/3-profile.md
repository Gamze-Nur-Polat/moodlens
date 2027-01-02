# Prompt 07.3: Profil ve ayarlar

- **Gereksinim:** FR-02
- **Girdi:** 00-common-rules; 04-authentication/1

## Görev

Kullanıcının hesabını yönettiği profil ekranını yaz.

## Ekran ve davranış

- Ad, e-posta ve rol; ad düzenleme.
- Danışan: danışmanının profili. Danışman: kendi profili.
- Şifre yenileme e-postası, veri kullanım metni, çıkış.

## Yetkilendirme

- Kullanıcı yalnızca kendi görünen adını değiştirebilir.

## Çıktı

- `lib/screens/home/profile_screen.dart`

## Kontrol

- Ad değişince ana sayfadaki selamlama da değişir.
