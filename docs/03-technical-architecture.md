# 03 - Teknik Mimari

## Katmanlar

```
Ekran (screens) → Provider (Riverpod) → Repository → Firebase
                                      → Service    → ML Kit + LiteRT (cihazda)
```

| Klasör | Sorumluluk | Bağımlı olabileceği yer |
|---|---|---|
| `lib/core` | Tema, yetki anahtarları, doğrulama, hata metinleri | - |
| `lib/models` | Değişmez veri sınıfları, `fromMap` | - |
| `lib/services` | Yüz bulma ve duygu modeli | core, models |
| `lib/repositories` | Tüm Firestore ve Auth çağrıları | core, models |
| `lib/providers` | Bağımlılıklar ve canlı veri akışları | repositories, services |
| `lib/widgets` | Ortak arayüz parçaları | providers, core |
| `lib/screens` | Ekranlar | widgets, providers |

## Kararlar

| Karar | Neden |
|---|---|
| Riverpod `StreamProvider` | Firestore değişiklikleri ekrana kendiliğinden yansır; yükleniyor ve hata durumu hazır gelir |
| Sunucu fonksiyonu yok | Yetkiler güvenlik kurallarıyla uygulanır, kurulum sade kalır |
| Sıralama istemcide | Eşitlik filtresi ve sıralamayı birlikte kullanmak bileşik indeks gerektirir |
| Paylaşım `sharedWith` alanında | Danışmanın sorgusu tek alanla sınırlanır ve kuralla doğrulanır |
| Yüz kırpma saf Dart | Cihaz olmadan birim testi yazılabilir |

## Kod kuralları

1. Ekranlar Firestore'a doğrudan erişmez, repository kullanır.
2. Asenkron veri `AsyncView`, kullanıcı işlemi `runAction` ile gösterilir.
3. Yetki denetimi rol adına göre değil `Perm` anahtarına göre yapılır. Tek istisna korunan `admin` rolü ve danışan/danışman eşlemesidir.
4. Yeni koleksiyon eklenince `firestore.rules`, 04 ve 06 birlikte güncellenir.
5. Kod `flutter analyze` uyarısı vermeden commit edilmez.

## Bilinen sınırlar

- Bildirimler uygulama içidir, uygulama kapalıyken telefona bildirim gitmez.
- Danışman değişince eski paylaşımları danışanın uygulaması kaldırır. Danışan bu sırada uygulamayı kullanmıyorsa eski danışman daha önce paylaşılmış kayıtları görmeye devam edebilir.
- `daily_stats` sayaçlarını istemci artırır. Kurallar her yazmayı 1 ile sınırlar, ancak tekrar eden yazmaları engellemez.
