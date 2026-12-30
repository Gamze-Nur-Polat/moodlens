# 06 - Kimlik Doğrulama ve Yetkilendirme

## Kimlik doğrulama

- Firebase Authentication, e-posta ve şifre. Şifreler uygulamada veya Firestore'da tutulmaz.
- Oturum durumunu `AuthGate` izler ve uygun ekranı açar.
- Yeni hesap her zaman `client` rolüyle açılır. Bunu güvenlik kuralı zorunlu tutar.

## Yetki modeli

`users.roleId → roles.permissions`. Yetkiler tek yerde, `roles` koleksiyonunda durur. Hem arayüz (`permissionsProvider`) hem güvenlik kuralları (`can()`) bu listeyi okur.

| Yetki | Danışan | Danışman | Admin | Gözlemci |
|---|:-:|:-:|:-:|:-:|
| moods.write | ✓ | | | |
| tasks.complete | ✓ | | | |
| appointments.request | ✓ | | | |
| clients.read | | ✓ | | |
| tasks.manage | | ✓ | | |
| appointments.manage | | ✓ | | |
| session_notes.manage | | ✓ | | |
| users.manage | | | ✓ | |
| roles.manage | | | ✓ | |
| assignments.manage | | | ✓ | |
| exercises.manage | | | ✓ | |
| audit.read | | | ✓ | |
| stats.global.read | | | ✓ | ✓ |

## Backend denetimi

Arayüzde ekran gizlemek güvenlik sayılmaz. `firestore.rules` şunları uygular:

- Tanımlanmayan her erişim reddedilir.
- Kapatılan hesap (`isActive: false`) veri okuyamaz ve yazamaz. İstisna: kendi kullanıcı ve onay belgesi ile rol, duygu türü ve kendi ataması gibi durumunu göstermeye yarayan belgeler okunabilir.
- Danışan yalnızca atanmış danışmanıyla paylaşabilir.
- Danışman yalnızca `sharedWith` alanı kendisi olan kayıtları okur.
- Admin günlükleri ve seans notlarını okuyamaz.
- Admin kendi rolünü değiştiremez. Admin olmayan biri kimseyi admin yapamaz.
- `roles` belgelerini yalnızca `admin` rolü değiştirir; `roles.manage` yetkisi başka role verilirse yalnızca ekran görünür, yazma reddedilir.
- Denetim ve onay kayıtları değiştirilemez, silinemez.
