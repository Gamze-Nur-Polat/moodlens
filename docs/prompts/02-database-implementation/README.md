# 02 - Veri modelleri ve başlangıç verileri

- **Amaç:** docs/04 içindeki 16 koleksiyonun Dart karşılığını ve ilk kurulum verilerini oluşturmak.
- **Gereksinimler:** FR-01 - FR-19
- **Dokümanlar:** docs/04-database-design.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 02.1 | [Kullanıcı ve yönetim modelleri](1-user-models.md) | `user_models.dart`, `parse.dart` |
| 02.2 | [Duygu ve günlük modelleri](2-mood-models.md) | `mood_models.dart` |
| 02.3 | [Takip modelleri](3-care-models.md) | `care_models.dart` |
| 02.4 | [Başlangıç verileri](4-seed-data.md) | `admin_repository.dart` |

## Diğer modüllerle ilişki

Bütün repository sınıfları bu modelleri kullanır.

## Testler

Birim testi: rol yetkileri ve bilinmeyen durum

## Kabul ölçütleri

- Eksik alanlı belge uygulamayı çökertmez.
- Başlangıç verilerinden sonra dört rol Roller ekranında görünür.
