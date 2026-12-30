# Prompt 05: Kullanıcı yönetimi

**Gereksinimler:** FR-15, FR-17
**Girdi dokümanları:** 00-common-rules, 06, modules/user-role-management
**İlgili kod:** `admin_repository.dart`, `users_screen.dart`, `user_detail_screen.dart`, `audit_log_screen.dart`

## Prompt

### Görev
Admin'in kullanıcıları arayıp rolünü, durumunu ve danışmanını yönettiği ekranları yaz.

### Veri modeli
- `users`, `client_assignments` (belge kimliği danışan uid), `audit_logs`

### Ekran ve davranış
- Kullanıcılar: ad veya e-posta araması, role göre filtre.
- Kullanıcı ayrıntısı: rol listesi, danışman listesi, hesap açık anahtarı.
- İşlem kayıtları: son 100 işlem.

### İş kuralları
- Bir danışanın tek danışmanı olur.
- Yalnızca açık hesaplı danışmanlar atanabilir.
- Hesap silinmez, kapatılır.

### Backend iletişimi
- Her yönetim işlemi denetim kaydıyla aynı batch içinde yazılır.

### Yetkilendirme
- `users.manage`, `assignments.manage`, `audit.read`
- Admin kendi rolünü ve durumunu değiştiremez.

### Hata yönetimi ve doğrulama
- İşlem başarısızsa liste eski değerini korur ve neden gösterilir.

### Diğer modüllerle ilişki
- Atama değişince Günlük modülü eski paylaşımları kaldırır.

### Test senaryoları
- T-11, T-12, R-03

## Kabul ölçütleri

- Rol değişince kullanıcının menüsü yeniden giriş gerekmeden değişir.
