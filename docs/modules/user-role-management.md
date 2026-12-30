# Modül: Kullanıcı ve Rol Yönetimi

**Amaç:** Hesap, rol, yetki ve danışman atamalarını merkezi yönetmek. Gereksinimler: FR-01, FR-02, FR-03, FR-15, FR-16, FR-17.

**Koleksiyonlar:** `users`, `roles`, `consents`, `client_assignments`, `audit_logs`

## İş kuralları

- Ad en çok 80 karakter, şifre en az 8 karakterdir.
- Hesap silinmez, kapatılır. Admin yeniden açabilir.
- Yalnızca danışman rolündeki aktif kullanıcı atanabilir.
- Admin rolünün yetkileri ekrandan değiştirilemez.
- Rol, durum, atama ve yetki değişiklikleri `audit_logs` içine yazılır.
- İlk admin Firebase konsolundan belirlenir ve başlangıç verilerini yükler.

## Ekranlar

Giriş, Kayıt, Kaydı tamamla, Kullanıcılar, Kullanıcı ayrıntısı, Roller ve yetkiler, İşlem kayıtları

**Yetki:** `users.manage`, `roles.manage`, `assignments.manage`, `audit.read`

**Testler:** T-01, T-02, T-11, T-12, R-03
