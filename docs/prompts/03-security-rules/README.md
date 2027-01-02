# 03 - Firestore güvenlik kuralları

- **Amaç:** 16 koleksiyonun okuma ve yazma izinlerini sunucu tarafında uygulamak.
- **Gereksinimler:** NFR-02, FR-03, FR-08, FR-10, FR-16, FR-17
- **Dokümanlar:** docs/04-database-design.md, docs/06-authentication-authorization.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 03.1 | [Ortak fonksiyonlar](1-helper-functions.md) | `firestore.rules` |
| 03.2 | [Kullanıcı ve yönetim kuralları](2-user-admin-rules.md) | `firestore.rules` |
| 03.3 | [Duygu ve günlük kuralları](3-mood-rules.md) | `firestore.rules` |
| 03.4 | [Takip kuralları](4-care-rules.md) | `firestore.rules` |
| 03.5 | [Kural testleri](5-rules-tests.md) | `07-test-plan.md` |

## Diğer modüllerle ilişki

Bütün repository sınıfları bu kurallara bağlıdır.

## Testler

T-07, T-08, R-01 - R-06

## Kabul ölçütleri

- Kurallar Firebase konsolunda hatasız yayınlanır.
- Tanımlanmayan her erişim reddedilir.
