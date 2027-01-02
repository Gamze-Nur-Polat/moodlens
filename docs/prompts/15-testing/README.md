# 15 - Test

- **Amaç:** Her gereksinimin çalıştığını birim, rol ve kural testleriyle göstermek.
- **Gereksinimler:** FR-01 - FR-19
- **Dokümanlar:** docs/02-functional-requirements.md, docs/07-test-plan.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 15.1 | [Birim testleri](1-unit-tests.md) | `logic_test.dart` |
| 15.2 | [Rol bazlı elle testler](2-manual-role-tests.md) | `07-test-plan.md` |
| 15.3 | [Değişiklik sonrası denetim](3-regression.md) | `07-test-plan.md`, `prompt-log.md` |

## Diğer modüllerle ilişki

Her test senaryosu 02 içindeki bir gereksinime bağlanır.

## Testler

T-01 - T-14, R-01 - R-06

## Kabul ölçütleri

- `flutter analyze` ve `flutter test` hatasız biter.
- docs/07 içindeki her satırın sonucu yazılıdır.
