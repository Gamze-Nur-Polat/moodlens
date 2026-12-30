# Prompt 03: Kimlik doğrulama

**Girdi dokümanları:** 06, modules/user-role-management

**Çıktı:** `auth_repository.dart`, `screens/auth/`, `AuthGate`

## Prompt

E-posta ve şifreyle kayıt, giriş, çıkış ve şifre yenileme akışını yaz.

- Kayıt ekranında veri kullanım metnini göster; onay olmadan devam etme.
- Kullanıcı ve onay belgesini tek batch ile oluştur, rol her zaman `client` olsun.
- Hesap açılıp profil yazılamazsa kullanıcıya kaydı tamamlama ekranı göster.
- `AuthGate`: yükleniyor, oturum kapalı, profil eksik, hesap kapalı ve açık durumlarını ayır.
- Şifre yenilemede e-postanın kayıtlı olup olmadığını belli etme.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- T-01, T-02 ve T-11 geçer.
- Kayıt sırasında başka rol gönderilirse kural reddeder.
