# 07 - Test Planı

## Otomatik testler

`test/logic_test.dart`: doğrulama, Türkçe arama, tahmin eşiği, sayımlar, rol yetkileri ve yüz ön işleme.

```bash
flutter analyze
flutter test
```

## Elle yapılacak testler

Sonuç sütununa test yapıldıktan sonra **Geçti** veya **Kaldı** ve tarih yazılır.

| No | Senaryo | Beklenen | Sonuç |
|---|---|---|---|
| T-01 | Onay vermeden kayıt olmaya çalış | Uyarı çıkar, hesap açılmaz | Geçti, 31.12.2026 |
| T-02 | Yanlış şifreyle giriş yap | "E-posta veya şifre hatalı" | Geçti, 30.12.2026 |
| T-03 | Galeriden fotoğraf seç, tahmini değiştir, kaydet | Günlükte seçilen duygu görünür | Geçti, 02.01.2027 |
| T-04 | Yüz olmayan fotoğraf seç | "Yüz bulunamadı" uyarısı | Geçti, 31.12.2026 |
| T-05 | Günlük ekle, düzenle, ara, sil | Liste her adımda güncellenir | Geçti, 31.12.2026 |
| T-06 | Danışman atanmamışken paylaşmayı dene | Paylaşım kapalı görünür | Geçti, 31.12.2026 |
| T-07 | İki kayıt ekle, birini paylaş, danışman hesabıyla bak | Yalnızca paylaşılan kayıt görünür | Geçti, 30.12.2026 |
| T-08 | Paylaşımı kapat, danışman hesabıyla bak | Kayıt danışmanda görünmez | Geçti, 30.12.2026 |
| T-09 | Danışman görev verir, danışan tamamlar | Bildirim gelir, görev Tamamlanan'a geçer | Geçti, 30.12.2026 |
| T-10 | Danışan randevu ister, danışman onaylar | Durum "Planlandı" olur | Geçti, 30.12.2026 |
| T-11 | Admin bir hesabı kapatır | O hesapta "Hesabınız kapatılmış" çıkar | Geçti, 31.12.2026 |
| T-12 | Admin rol değiştirir | Menü yeni role göre değişir, işlem kaydı oluşur | Geçti, 30.12.2026 |
| T-13 | Gözlemci hesabıyla gir | Yalnızca istatistik ve profil görünür | Geçti, 30.12.2026 |
| T-14 | İnterneti kapatıp kayıt ekle | Bağlantı uyarısı çıkar | Geçti, 31.12.2026 |

## Güvenlik kuralı testleri

Firebase konsolunda **Firestore > Rules > Rules Playground** ile denenir.

| No | İşlem | Kimlik | Beklenen | Sonuç |
|---|---|---|---|---|
| R-01 | `get` paylaşılmamış `journal_entries` belgesi | Danışman | Ret | |
| R-02 | `get` `journal_entries` belgesi | Admin | Ret | |
| R-03 | `get` başka kullanıcının `users` belgesi | Danışan | Ret | |
| R-04 | `get` `daily_stats` belgesi | Danışan | Ret | |
| R-05 | `get` `daily_stats` belgesi | Gözlemci | İzin | |
| R-06 | `get` herhangi bir belge | Oturumsuz | Ret | |
