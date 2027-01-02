# 01 - Proje kurulumu

- **Amaç:** Uygulamanın iskeletini, temasını ve bütün modüllerin kullanacağı ortak parçaları kurmak.
- **Gereksinimler:** NFR-03, NFR-04, NFR-05, NFR-06
- **Dokümanlar:** docs/03-technical-architecture.md, docs/05-ui-ux-guidelines.md

## Promptlar

Sırayla uygulanır. Her adım 00-common-rules ile birlikte verilir, kontrolü geçmeden sonrakine geçilmez.

| Adım | Prompt | Çıktı |
|---|---|---|
| 01.1 | [İskelet ve tema](1-skeleton-theme.md) | `pubspec.yaml`, `main.dart`, `app.dart`, `theme.dart` |
| 01.2 | [Ortak bileşenler](2-common-widgets.md) | `common.dart` |
| 01.3 | [Hata, doğrulama ve biçim yardımcıları](3-core-helpers.md) | `errors.dart`, `validators.dart`, `formatters.dart` |

## Diğer modüllerle ilişki

Bütün modüller buradaki bileşenleri kullanır.

## Testler

Birim testleri: doğrulama, arama, gün anahtarı; T-14

## Kabul ölçütleri

- `flutter analyze` hatasızdır.
- Uygulama açık ve koyu temada Türkçe açılır.
