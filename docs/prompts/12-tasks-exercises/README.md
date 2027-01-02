# 12 - Görevler ve egzersizler

- **Amaç:** Danışmanın görev vermesini, danışanın tamamlamasını ve adminin egzersizleri yönetmesini sağlamak.
- **Gereksinimler:** FR-11, FR-18
- **Dokümanlar:** docs/modules/counselor-tracking.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 12.1 | [Görev ve egzersiz verisi](1-data.md) | `care_repository.dart` |
| 12.2 | [Görev listesi](2-task-list.md) | `tasks_screen.dart` |
| 12.3 | [Görev verme ve düzenleme](3-task-edit.md) | `task_edit_screen.dart` |
| 12.4 | [Egzersiz yönetimi](4-exercises.md) | `exercises_screen.dart` |

## Diğer modüllerle ilişki

Bildirim ve Ana sayfa modüllerini besler.

## Testler

T-09

## Kabul ölçütleri

- Danışman yalnızca kendi danışanına görev verir.
- Tamamlanan görev Tamamlanan bölümüne geçer.
