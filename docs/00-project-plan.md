# 00 - Proje Takvimi

Başlangıç: 22 Aralık 2026. Hedef teslim: 12 Ocak 2027.

## 1. Hafta: Analiz, tasarım ve kurulum

| Tarih | İş | Çıktı |
|---|---|---|
| 22 Aralık | Kapsam ve depo | README, 00, 01, prompt-log |
| 23 Aralık | Fonksiyonel gereksinimler | 02-functional-requirements.md |
| 24 Aralık | Mimari ve veritabanı | 03-technical-architecture.md, 04-database-design.md |
| 25 Aralık | Arayüz ve yetkilendirme | 05-ui-ux-guidelines.md, 06-authentication-authorization.md |
| 26 Aralık | Modül ve prompt dokümanları | docs/modules/, docs/prompts/ |
| 27 Aralık | Flutter ve Firebase kurulumu | Emülatörde açılan boş uygulama |
| 28 Aralık | Duygu modeli denemesi | Modelin çalıştığını gösteren örnek ekran |

## 2. Hafta: Temel modüller

| Tarih | İş | Çıktı |
|---|---|---|
| 29 Aralık | Tema, navigasyon, ortak bileşenler | Loading, Error, Empty bileşenleri |
| 30 Aralık | Kayıt, giriş, oturum, onay | 3 ekran |
| 31 Aralık | Roller ve Firestore güvenlik kuralları | Kurallar ve kural testleri |
| 1 Ocak | Boş gün | Gecikme payı |
| 2 Ocak | Kamera analizi ve sonuç | 2 ekran |
| 3 Ocak | Duygu günlüğü | 3 ekran |
| 4 Ocak | Ana sayfa ve istatistikler | 2 ekran |

## 3. Hafta: Danışman, yönetim ve teslim

| Tarih | İş | Çıktı |
|---|---|---|
| 5 Ocak | Danışan listesi ve detayı | 2 ekran |
| 6 Ocak | Görevler ve egzersizler | 2 ekran |
| 7 Ocak | Randevular ve bildirimler | 2 ekran |
| 8 Ocak | Profil/ayarlar, kullanıcı ve rol yönetimi | 2 ekran |
| 9 Ocak | Rol bazlı testler | Test sonuçları |
| 10 Ocak | Hata düzeltme, gerçek cihaz denemesi | Kararlı sürüm |
| 11 Ocak | Doküman ve kod tutarlılık kontrolü, APK | Teslim paketi |
| 12 Ocak | Teslim | |

## Karar noktası

28 Aralık'ta duygu modeli kabul edilebilir şekilde çalışmazsa ML Kit gülümseme olasılığı ve kullanıcının elle duygu seçimi birlikte kullanılır. Bu durumda ilgili dokümanlar güncellenir.

## Commit kuralları

- Her commit o gün gerçekten yapılan tek bir işi içerir.
- Mesaj biçimi: `tür: kısa açıklama`. Türler: `docs`, `feat`, `fix`, `test`, `chore`.
- API anahtarı, parola ve gerçek kullanıcı verisi depoya eklenmez.
