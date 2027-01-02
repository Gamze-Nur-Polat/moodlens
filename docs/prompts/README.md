# Prompt Klasörü

Uygulama tek bir büyük prompt yerine 15 modüle ve 50 küçük adıma bölünmüştür. Her klasör bir modül, her dosya tek bir iştir.

## Kullanım

1. [00-common-rules.md](00-common-rules.md) verilir.
2. Modül klasöründeki README okunur, adımlar numara sırasıyla verilir.
3. Her adımdan sonra **Kontrol** maddeleri denenir.
4. İstek ve sonucu [prompt-log.md](prompt-log.md) dosyasına yazılır.
5. Sonraki değişiklikler [16-change-request-template.md](16-change-request-template.md) ile istenir.

## Neden bölündü?

- Küçük istekte yapay zekânın çıktısı kısa olur, satır satır incelenebilir.
- Hata hangi adımda çıktıysa yalnızca o adım yenilenir.
- Bir değişikliğin hangi prompt'u, dosyayı ve testi etkilediği görülür.

## Modüller

| Klasör | Modül | Adım | Gereksinimler |
|---|---|---|---|
| [01-project-setup](01-project-setup/README.md) | Proje kurulumu | 3 | NFR-03, NFR-04, NFR-05, NFR-06 |
| [02-database-implementation](02-database-implementation/README.md) | Veri modelleri ve başlangıç verileri | 4 | FR-01 - FR-19 |
| [03-security-rules](03-security-rules/README.md) | Firestore güvenlik kuralları | 5 | NFR-02, FR-03, FR-08, FR-10, FR-16, FR-17 |
| [04-authentication](04-authentication/README.md) | Kimlik doğrulama | 3 | FR-01, FR-02, FR-03 |
| [05-user-management](05-user-management/README.md) | Kullanıcı yönetimi | 4 | FR-15, FR-17 |
| [06-role-management](06-role-management/README.md) | Rol ve yetki yönetimi | 2 | FR-16 |
| [07-dashboard](07-dashboard/README.md) | Ana sayfa ve menü | 3 | FR-03, FR-14, FR-15 |
| [08-emotion-analysis](08-emotion-analysis/README.md) | Duygu analizi | 4 | FR-04, FR-05, NFR-01 |
| [09-journal](09-journal/README.md) | Duygu günlüğü | 4 | FR-06, FR-07, FR-08 |
| [10-statistics](10-statistics/README.md) | İstatistik ve raporlama | 3 | FR-09, FR-19 |
| [11-client-tracking](11-client-tracking/README.md) | Danışan takibi | 4 | FR-10, FR-13 |
| [12-tasks-exercises](12-tasks-exercises/README.md) | Görevler ve egzersizler | 4 | FR-11, FR-18 |
| [13-appointments](13-appointments/README.md) | Randevular | 2 | FR-12 |
| [14-notifications](14-notifications/README.md) | Bildirimler | 2 | FR-14 |
| [15-testing](15-testing/README.md) | Test | 3 | FR-01 - FR-19 |

## Adım promptunun başlıkları

Her dosyada Görev, Çıktı ve Kontrol bulunur. Veri modeli, Ekran ve davranış, İş kuralları, Backend iletişimi, Yetkilendirme ve Hata yönetimi başlıkları adımın konusuna göre eklenir.
