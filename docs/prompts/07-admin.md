# Prompt 07: Yönetim

**Girdi dokümanları:** 06, modules/user-role-management

**Çıktı:** `admin_repository.dart`, `screens/admin/`

## Prompt

Kullanıcı arama ve filtreleme, rol ve durum değiştirme, danışman atama, rol yetkilerini düzenleme, egzersiz yönetimi ve işlem kayıtları ekranlarını yaz.

- Alt menü kullanıcının yetkilerinden üretilsin, rol adına göre yazılmasın.
- Admin kendi rolünü ve durumunu değiştiremesin, admin rolünün yetkileri kilitli olsun.
- Her yönetim işlemi denetim kaydıyla aynı batch içinde yazılsın.
- Günlük içeriği hiçbir yönetim ekranında görünmesin.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- T-11, T-12 ve T-13 geçer.
- Yapılan her yönetim işlemi İşlem kayıtları ekranında görünür.
