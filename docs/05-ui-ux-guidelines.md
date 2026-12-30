# 05 - Arayüz ve Kullanıcı Deneyimi

## Ekranlar (25)

| No | Ekran | Kim görür? |
|---|---|---|
| 1 | Giriş | Oturumu kapalı kullanıcı |
| 2 | Kayıt | Oturumu kapalı kullanıcı |
| 3 | Kaydı tamamla | Profili yarım kalan kullanıcı |
| 4 | Ana sayfa | Herkes, role göre içerik |
| 5 | Bildirimler | Herkes |
| 6 | Profil ve ayarlar | Herkes |
| 7 | Duygu analizi | Danışan |
| 8 | Analiz sonucu | Danışan |
| 9 | Duygu günlüğü (arama ve filtre) | Danışan |
| 10 | Günlük kaydı | Danışan |
| 11 | Kayıt ekle/düzenle | Danışan |
| 12 | İstatistiklerim | Danışan |
| 13 | Görevler | Danışan, danışman |
| 14 | Randevular | Danışan, danışman |
| 15 | Danışanlarım | Danışman |
| 16 | Danışan ayrıntısı | Danışman |
| 17 | Görev ver/düzenle | Danışman |
| 18 | Danışman profili | Danışman düzenler, danışan okur |
| 19 | Kullanıcılar | Admin |
| 20 | Kullanıcı ayrıntısı | Admin |
| 21 | Roller ve yetkiler | Admin |
| 22 | İşlem kayıtları | Admin |
| 23 | Egzersizler | Admin |
| 24 | Egzersiz ekle/düzenle | Admin |
| 25 | Genel istatistikler | Admin, gözlemci |

## Ana akış

Giriş → Ana sayfa → Duygu analizi → Analiz sonucu → Kayıt ekle → Günlük

## Alt menü

| Rol | Sekmeler |
|---|---|
| Danışan | Ana sayfa, Günlük, Görevler, Randevular, Profil |
| Danışman | Ana sayfa, Danışanlar, Görevler, Randevular, Profil |
| Admin | Ana sayfa, Kullanıcılar, Egzersizler, İstatistik, Profil |
| Gözlemci | Ana sayfa, İstatistik, Profil |

## Kurallar

- Material 3, ana renk `#2F6F73`. Renkler temadan alınır, açık ve koyu tema desteklenir.
- Duygu yalnızca renkle anlatılmaz; emoji ve adıyla birlikte gösterilir.
- Simge düğmelerinin açıklaması (`tooltip`) vardır.
- Silmeden önce onay istenir. İşlem sürerken düğme kapatılır.
- Boş ekran metni kullanıcıya neden boş olduğunu söyler.
- Duygu sonucu kesin ifade edilmez: "Tahmin: Mutluluk. Doğru mu?"
