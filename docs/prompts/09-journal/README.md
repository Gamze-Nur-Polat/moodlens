# 09 - Duygu günlüğü

- **Amaç:** Duyguyu, yoğunluğunu ve notu saklamak; isteğe bağlı olarak danışmanla paylaşmak.
- **Gereksinimler:** FR-06, FR-07, FR-08
- **Dokümanlar:** docs/modules/journal.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 09.1 | [Veri erişimi](1-data.md) | `mood_repository.dart`, `providers.dart` |
| 09.2 | [Liste, arama ve ayrıntı](2-list-search.md) | `journal_list_screen.dart`, `journal_detail_screen.dart` |
| 09.3 | [Ekleme ve düzenleme formu](3-edit-form.md) | `journal_edit_screen.dart` |
| 09.4 | [Danışmanla paylaşım](4-sharing.md) | `mood_repository.dart`, `journal_edit_screen.dart`, `firestore.rules` |

## Diğer modüllerle ilişki

Analiz modülünden veri alır; İstatistik ve Danışan takibi modüllerine veri verir.

## Testler

T-05, T-06, T-07, T-08

## Kabul ölçütleri

- Kayıt varsayılan olarak özeldir.
- Paylaşımı kapatılan kayıt danışmanda görünmez.
