# Prompt 00: Ortak Kurallar

Bu bölüm, modül klasörlerindeki her adım prompt'unun başına eklenir.

## Rol ve bağlam

Flutter 3.47 ve Dart 3.13 ile MoodLens adlı Android uygulamasını geliştiriyorsun. Uygulama yüz ifadesinden duygu tahmini yapar, duygu günlüğü tutar ve danışman takibi sunar. Backend Firebase Authentication ve Cloud Firestore'dur.

## Mimari kurallar

- Akış `screens → providers → repositories → Firebase` biçimindedir. Ekran Firestore'a doğrudan erişmez.
- Durum yönetimi Riverpod ile yapılır. Canlı veri `StreamProvider` ile okunur.
- Modeller değişmezdir ve `fromMap` ile oluşturulur. Eksik alan güvenli varsayılan değer alır.
- Yetki denetimi `Perm` anahtarlarıyla yapılır, rol adına göre ekran açılmaz.

## Kod kuralları

- Değişken ve sınıf adları İngilizce, kullanıcı metinleri Türkçedir.
- Asenkron veri `AsyncView`, kullanıcı işlemi `runAction` ile gösterilir.
- Yeni paket eklemeden önce gerekçesini yaz. Bakımı bırakılmış paket kullanma.
- `flutter analyze` uyarı vermemelidir.

## Çalışma biçimi

- Dokümanlarda olmayan özellik ekleme. Belirsiz noktayı varsayma, sor.
- Yalnızca istenen adımı yap ve o adımın Çıktı bölümündeki dosyaları değiştir. Ortak dosyada değişiklik gerekiyorsa önce belirt.
- Koleksiyon, yetki veya ekran değişirse `firestore.rules` ile docs/04, 05 ve 06'yı birlikte güncelle.
- Çıktının sonunda değişen dosyaları ve yapılması gereken elle testleri listele.
