# 02 - Fonksiyonel Gereksinimler

## Gereksinimler ve izlenebilirlik

| No | Gereksinim | Modül | Prompt | Kod |
|---|---|---|---|---|
| FR-01 | Kullanıcı e-posta ve şifreyle kayıt olur, veri kullanımını onaylamadan hesap açamaz | user-role-management | 03 | `screens/auth/register_screen.dart` |
| FR-02 | Kullanıcı giriş ve çıkış yapar, oturumu açık kalır, şifresini yenileyebilir | user-role-management | 03 | `app.dart`, `login_screen.dart` |
| FR-03 | Kapatılan hesap korumalı alana giremez | user-role-management | 03 | `app.dart`, `firestore.rules` |
| FR-04 | Danışan kamera veya galeriden fotoğrafla duygu tahmini alır | emotion-analysis | 04 | `services/emotion_service.dart` |
| FR-05 | Danışan tahmini onaylar veya değiştirir; model emin değilse seçim ona bırakılır | emotion-analysis | 04 | `analysis_result_screen.dart` |
| FR-06 | Danışan kamera kullanmadan da kayıt ekler | journal | 05 | `journal_edit_screen.dart` |
| FR-07 | Danışan günlüğünü ekler, okur, düzenler, siler, arar ve filtreler | journal | 05 | `screens/journal/` |
| FR-08 | Danışan bir kaydı danışmanıyla paylaşır ve paylaşımı geri alır | journal | 05 | `mood_repository.dart` |
| FR-09 | Danışan 7, 30 ve 90 günlük duygu dağılımını görür | statistics | 05 | `stats_screen.dart` |
| FR-10 | Danışman yalnızca kendi danışanlarını ve paylaşılan kayıtları görür | counselor-tracking | 06 | `screens/counselor/` |
| FR-11 | Danışman görev verir, düzenler, siler; danışan görevi tamamlar | counselor-tracking | 06 | `tasks_screen.dart`, `task_edit_screen.dart` |
| FR-12 | Danışan randevu ister; danışman onaylar, oluşturur, tamamlar veya iptal eder | counselor-tracking | 06 | `appointments_screen.dart` |
| FR-13 | Danışman yalnızca kendisinin gördüğü seans notları tutar | counselor-tracking | 06 | `client_detail_screen.dart` |
| FR-14 | Görev ve randevu işlemleri karşı tarafa bildirim üretir | notification | 06 | `care_repository.dart` |
| FR-15 | Admin kullanıcıların rolünü, durumunu ve danışmanını yönetir | user-role-management | 07 | `users_screen.dart`, `user_detail_screen.dart` |
| FR-16 | Admin rollerin yetkilerini merkezi olarak değiştirir | user-role-management | 07 | `roles_screen.dart` |
| FR-17 | Yönetim işlemleri değiştirilemeyen kayıt olarak tutulur | user-role-management | 07 | `audit_log_screen.dart` |
| FR-18 | Admin egzersizleri yönetir | counselor-tracking | 07 | `exercises_screen.dart` |
| FR-19 | Gözlemci ve admin yalnızca anonim toplamları görür | statistics | 07 | `global_stats_screen.dart` |

## Fonksiyonel olmayan gereksinimler

| No | Gereksinim |
|---|---|
| NFR-01 | Yüz görüntüsü sunucuya gönderilmez |
| NFR-02 | Her yetki Firestore güvenlik kurallarında da denetlenir |
| NFR-03 | Veri okuyan her ekran Loading, Error ve Empty durumunu gösterir |
| NFR-04 | İçerik geniş ekranda 640 piksel ile sınırlanır, dar ekranda tam genişlik kullanır |
| NFR-05 | Sunucudan 20 saniyede yanıt gelmezse kullanıcı bilgilendirilir |
| NFR-06 | Arayüz Türkçedir, açık ve koyu temayı destekler |
