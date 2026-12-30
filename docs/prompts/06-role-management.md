# Prompt 06: Rol ve yetki yönetimi

**Gereksinimler:** FR-16
**Girdi dokümanları:** 00-common-rules, 06, modules/user-role-management
**İlgili kod:** `core/permissions.dart`, `roles_screen.dart`

## Prompt

### Görev
Rollerin yetkilerini merkezi olarak gösteren ve değiştiren ekranı yaz.

### Veri modeli
- `roles`: name, permissions[]

### Ekran ve davranış
- Her rol açılır satırdır; içinde 13 yetki Türkçe adıyla onay kutusu olarak görünür.

### İş kuralları
- Yetki anahtarları `Perm` sınıfında tek yerde tanımlanır.
- Admin rolü kilitlidir.

### Backend iletişimi
- Yetki listesi ve denetim kaydı birlikte yazılır.
- Değişiklik açık oturumlara canlı yansır.

### Yetkilendirme
- Ekranı `roles.manage` açar; yazmayı sunucuda yalnızca `admin` rolü yapabilir.

### Hata yönetimi ve doğrulama
- Yazma reddedilirse kutu eski durumunda kalır.

### Diğer modüllerle ilişki
- Menü, ekranlar ve güvenlik kuralları aynı listeyi okur.

### Test senaryoları
- T-12

## Kabul ölçütleri

- Bir yetki kapatılınca ilgili sekme o roldeki kullanıcıda kaybolur.
