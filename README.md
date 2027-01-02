# MoodLens

Yüz ifadesinden duygu tahmini yapan, kişisel duygu günlüğü ve danışman takibi sunan Flutter uygulaması.

> MoodLens tıbbi teşhis veya tedavi aracı değildir. Duygu sonuçları tahmindir ve kullanıcı tarafından düzeltilebilir.

## Özellikler

- Cihaz üzerinde duygu tahmini, fotoğraf sunucuya gönderilmez
- Duygu günlüğü, arama, filtre ve istatistikler
- Danışan ile danışman arasında isteğe bağlı kayıt paylaşımı
- Görev, egzersiz, randevu, seans notu ve uygulama içi bildirim
- Dört rol: Danışan, Danışman, Admin, Gözlemci
- 25 ekran, 16 Firestore koleksiyonu

## Teknolojiler

Flutter 3.47, Dart 3.13, Riverpod, Firebase Authentication, Cloud Firestore, Google ML Kit (yüz bulma), LiteRT/TFLite (duygu modeli)

## Kurulum

1. Firebase konsolunda bir proje açın ve `com.gamzenurpolat.moodlens` paket adıyla Android uygulaması ekleyin.
2. **Authentication > Sign-in method** bölümünde E-posta/Şifre yöntemini açın.
3. **Firestore Database** oluşturun ve `firestore.rules` içeriğini **Rules** sekmesinde yayınlayın.
4. Firebase değerlerini `lib/firebase_options.dart` dosyasına yazın.
5. Uygulamayı çalıştırın:

```bash
flutter pub get
flutter run
```

### İlk admin

1. Uygulamadan normal şekilde kayıt olun.
2. Firestore'da `users/{kimliğiniz}` belgesindeki `roleId` alanını `admin` yapın.
3. Ana sayfadaki **Başlangıç verilerini yükle** düğmesine basın. Roller, duygu türleri ve egzersizler oluşur.

## Testler

```bash
flutter analyze
flutter test
```

Elle yapılacak rol ve ekran testleri: [docs/07-test-plan.md](docs/07-test-plan.md)

## PDD dokümanları

| Doküman | İçerik |
|---|---|
| [00](docs/00-project-plan.md) | Takvim ve kapsam |
| [01](docs/01-project-overview.md) | Amaç, roller, riskler |
| [02](docs/02-functional-requirements.md) | Gereksinimler ve izlenebilirlik |
| [03](docs/03-technical-architecture.md) | Mimari ve kod kuralları |
| [04](docs/04-database-design.md) | Koleksiyonlar ve ilişkiler |
| [05](docs/05-ui-ux-guidelines.md) | Ekranlar ve tasarım kuralları |
| [06](docs/06-authentication-authorization.md) | Kimlik doğrulama ve yetkiler |
| [07](docs/07-test-plan.md) | Test planı |
| [modules](docs/modules/) | Modül gereksinimleri |
| [prompts](docs/prompts/) | 15 modül klasöründe 50 adım prompt'u ve prompt kaydı |
