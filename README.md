# Duygu Günlüğü

Yüz ifadelerinden duygu tahmini yapan, kişisel duygu günlüğü ve danışman takibi sunan mobil iyi oluş uygulaması.

> Bu uygulama tıbbi teşhis veya tedavi aracı değildir. Duygu sonuçları tahmindir ve kullanıcı tarafından düzeltilebilir.

## Durum

Proje dokümantasyon aşamasındadır. Güncel takvim: [docs/00-project-plan.md](docs/00-project-plan.md)

## Planlanan teknolojiler

- Flutter ve Dart (hedef platform: Android)
- Riverpod (durum yönetimi)
- Firebase Authentication ve Cloud Firestore
- Cihaz üzerinde çalışan TFLite duygu modeli

## Geliştirme yaklaşımı

Proje PDD (Prompt Driven Development) ile geliştirilir. Önce gereksinim yazılır, sonra prompt hazırlanır, üretilen kod incelenip test edilir.

| Klasör / dosya | İçerik |
|---|---|
| `docs/` | Ana analiz ve tasarım dokümanları |
| `docs/modules/` | Modül gereksinimleri |
| `docs/prompts/` | Prompt dokümanları |
| `docs/prompts/prompt-log.md` | Kullanılan prompt'ların kaydı |
