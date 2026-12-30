# Prompt 04: Kimlik doğrulama

**Gereksinimler:** FR-01, FR-02, FR-03
**Girdi dokümanları:** 00-common-rules, 06, modules/user-role-management
**İlgili kod:** `auth_repository.dart`, `screens/auth/`, `app.dart`

## Prompt

### Görev
E-posta ve şifreyle kayıt, giriş, çıkış, şifre yenileme ve oturum yönetimini yaz.

### Veri modeli
- `users`: email, displayName, roleId, isActive, createdAt
- `consents`: accepted, version, acceptedAt

### Ekran ve davranış
- Giriş: e-posta, şifre, Şifremi unuttum, Hesap oluştur.
- Kayıt: ad, e-posta, şifre, veri kullanım metni, onay kutusu.
- Kaydı tamamla: hesap açılıp profil yazılamadıysa görünür.

### İş kuralları
- Onay verilmeden hesap açılmaz.
- Oturum uygulama kapanınca da sürer.
- Kapatılan hesap korumalı ekrana giremez.

### Backend iletişimi
- Kullanıcı ve onay belgesi tek batch ile yazılır.
- `AuthGate` oturum ve kullanıcı belgesini canlı izler.

### Yetkilendirme
- Rol istemciden seçilemez, her zaman `client` yazılır.

### Hata yönetimi ve doğrulama
- E-posta biçimi ve en az 8 karakterli şifre denetlenir.
- Yanlış giriş için tek mesaj verilir: E-posta veya şifre hatalı.
- Şifre yenilemede adresin kayıtlı olup olmadığı belli edilmez.

### Diğer modüllerle ilişki
- Rol bilgisi Ana sayfa ve menü modüllerine aktarılır.

### Test senaryoları
- T-01, T-02, T-11

## Kabul ölçütleri

- Beş oturum durumu ayrı ekrana gider: yükleniyor, kapalı, profil eksik, hesap kapalı, açık.
