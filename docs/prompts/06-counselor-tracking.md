# Prompt 06: Danışman takibi ve bildirimler

**Girdi dokümanları:** modules/counselor-tracking, modules/notification

**Çıktı:** `care_repository.dart`, `screens/counselor/`, görev, randevu ve bildirim ekranları

## Prompt

Danışan listesi, danışan ayrıntısı, görev, randevu, seans notu, danışman profili ve bildirim ekranlarını yaz.

- Danışman yalnızca paylaşılan kayıtları görsün ve ekran bunu açıkça belirtsin.
- Görevler ve Randevular ekranı iki rolde de kullanılsın; davranış yetkiye göre değişsin.
- Randevu durum geçişleri modül dokümanındaki şemaya uysun.
- Bildirim metnine duygu veya günlük içeriği koyma.
- Bildirim yazılamazsa görev veya randevu işlemi başarılı sayılsın.

Ortak kurallar: Katmanlar ve kod kuralları için docs/03, veri alanları için docs/04, ekran kuralları için docs/05, yetkiler için docs/06 esas alınır. Dokümanda olmayan özellik ekleme. Belirsiz bir nokta varsa varsayım yapmadan sor.

## Kabul ölçütleri

- T-07, T-09 ve T-10 geçer.
- Danışman, atanmadığı danışana görev yazamaz.
