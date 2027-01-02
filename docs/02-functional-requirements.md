# 02 - Fonksiyonel Gereksinimler

## Gereksinimler ve izlenebilirlik

Prompt sütunu modül ve adım numarasıdır: 09.4, `docs/prompts/09-journal/` klasöründeki 4. adımdır.

| No | Gereksinim | Modül | Prompt | Kod |
|---|---|---|---|---|
| FR-01 | Kullanıcı e-posta ve şifreyle kayıt olur, veri kullanımını onaylamadan hesap açamaz | user-role-management | 03.2, 04.1, 04.2 | `screens/auth/register_screen.dart` |
| FR-02 | Kullanıcı giriş ve çıkış yapar, oturumu açık kalır, şifresini yenileyebilir | user-role-management | 04.1, 04.2, 04.3 | `app.dart`, `login_screen.dart` |
| FR-03 | Kapatılan hesap korumalı alana giremez | user-role-management | 03.1, 04.3 | `app.dart`, `firestore.rules` |
| FR-04 | Danışan kamera veya galeriden fotoğrafla duygu tahmini alır | emotion-analysis | 08.1, 08.2, 08.3 | `services/emotion_service.dart` |
| FR-05 | Danışan tahmini onaylar veya değiştirir; model emin değilse seçim ona bırakılır | emotion-analysis | 08.4 | `analysis_result_screen.dart` |
| FR-06 | Danışan kamera kullanmadan da kayıt ekler | journal | 08.3, 09.3 | `journal_edit_screen.dart` |
| FR-07 | Danışan günlüğünü ekler, okur, düzenler, siler, arar ve filtreler | journal | 09.1, 09.2, 09.3 | `screens/journal/` |
| FR-08 | Danışan bir kaydı danışmanıyla paylaşır ve paylaşımı geri alır | journal | 03.3, 09.4 | `mood_repository.dart` |
| FR-09 | Danışan 7, 30 ve 90 günlük duygu dağılımını görür | statistics | 10.2 | `stats_screen.dart` |
| FR-10 | Danışman yalnızca kendi danışanlarını ve paylaşılan kayıtları görür | counselor-tracking | 03.4, 11.1, 11.2, 11.3 | `screens/counselor/` |
| FR-11 | Danışman görev verir, düzenler, siler; danışan görevi tamamlar | counselor-tracking | 12.1, 12.2, 12.3 | `tasks_screen.dart`, `task_edit_screen.dart` |
| FR-12 | Danışan randevu ister; danışman onaylar, oluşturur, tamamlar veya iptal eder | counselor-tracking | 13.1, 13.2 | `appointments_screen.dart` |
| FR-13 | Danışman yalnızca kendisinin gördüğü seans notları tutar | counselor-tracking | 11.1, 11.3 | `client_detail_screen.dart` |
| FR-14 | Görev ve randevu işlemleri karşı tarafa bildirim üretir | notification | 14.1, 14.2 | `care_repository.dart` |
| FR-15 | Admin kullanıcıların rolünü, durumunu ve danışmanını yönetir | user-role-management | 05.1, 05.2, 05.3 | `users_screen.dart`, `user_detail_screen.dart` |
| FR-16 | Admin rollerin yetkilerini merkezi olarak değiştirir | user-role-management | 06.1, 06.2 | `roles_screen.dart` |
| FR-17 | Yönetim işlemleri değiştirilemeyen kayıt olarak tutulur | user-role-management | 05.1, 05.4 | `audit_log_screen.dart` |
| FR-18 | Admin egzersizleri yönetir | counselor-tracking | 12.1, 12.4 | `exercises_screen.dart` |
| FR-19 | Gözlemci ve admin yalnızca anonim toplamları görür | statistics | 10.1, 10.3 | `global_stats_screen.dart` |

## Fonksiyonel olmayan gereksinimler

| No | Gereksinim |
|---|---|
| NFR-01 | Yüz görüntüsü sunucuya gönderilmez |
| NFR-02 | Her yetki Firestore güvenlik kurallarında da denetlenir |
| NFR-03 | Veri okuyan her ekran Loading, Error ve Empty durumunu gösterir |
| NFR-04 | İçerik geniş ekranda 640 piksel ile sınırlanır, dar ekranda tam genişlik kullanır |
| NFR-05 | Sunucudan 20 saniyede yanıt gelmezse kullanıcı bilgilendirilir |
| NFR-06 | Arayüz Türkçedir, açık ve koyu temayı destekler |
