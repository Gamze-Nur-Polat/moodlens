# 01 - Projeye Genel Bakış

Uygulama adı: **MoodLens**

## 1. Amaç

Kullanıcının duygularını düzenli olarak fark etmesine ve kaydetmesine yardımcı olmak; isterse seçtiği kayıtları danışmanıyla paylaşabilmesini sağlamak.

## 2. Çözülen problem

- Danışanlar iki görüşme arasında yaşadıkları duyguları hatırlamakta zorlanabilir.
- Danışman, görüşmeler arasındaki değişimi düzenli olarak göremez.
- Elle günlük tutmak zahmetli geldiği için kolayca bırakılabilir.

Uygulama, yüz ifadesinden bir duygu önerisi sunarak kayıt tutmayı kolaylaştırır.

## 3. Roller

| Rol | Yapabildikleri | Yapamadıkları |
|---|---|---|
| Danışan | Analiz yapar, günlük tutar, paylaşacağı kayıtları seçer, görevlerini tamamlar | Başka kullanıcıların verisini göremez |
| Danışman | Kendisine atanmış danışanların paylaştığı kayıtları görür; görev, randevu ve seans notu oluşturur | Paylaşılmayan kayıtları göremez, danışan günlüğünü değiştiremez |
| Admin | Kullanıcıları, rolleri, danışman atamalarını ve içerikleri yönetir | Günlükleri ve seans notlarını okuyamaz |
| Gözlemci | Kimlik içermeyen toplu istatistikleri görür | Tekil kullanıcı verisini göremez, hiçbir veriyi değiştiremez |

Yeni kayıt olan herkes danışan rolüyle başlar. Diğer rolleri yalnızca admin atar.

## 4. Kapsam

**Kapsam içinde**

- Kayıt, giriş, oturum ve açık rıza onayı
- Kamerayla duygu tahmini ve sonucun kullanıcı tarafından düzeltilmesi
- Duygu günlüğü ve istatistikler
- Danışan takibi, görev, egzersiz ve randevu
- Uygulama içi bildirimler
- Kullanıcı ve rol yönetimi

**Kapsam dışında**

- Tıbbi teşhis ve tedavi önerisi
- Danışman ile canlı görüşme veya mesajlaşma
- Ödeme işlemleri
- Yüz tanıma ile kimlik belirleme

## 5. Temel kullanıcı akışı

1. Danışan kayıt olur ve veri kullanımına onay verir.
2. Kamerayla ifadesini analiz eder.
3. Uygulama bir duygu önerir; danışan bunu onaylar veya değiştirir.
4. İsterse günlük notu ekler ve kaydı danışmanıyla paylaşır.
5. Danışman paylaşılan kaydı görür ve görev ya da randevu oluşturur.

## 6. Gizlilik ve güvenlik ilkeleri

- Yüz görüntüsü cihazda işlenir, sunucuya gönderilmez ve uygulamanın geçici kopyası analizden sonra silinir.
- Kayıtlar varsayılan olarak özeldir; paylaşımı danışan açar ve geri alabilir.
- Kamera kullanmak zorunlu değildir; duygu elle de seçilebilir.
- Yetkiler hem arayüzde hem Firestore güvenlik kurallarında uygulanır.
- Uygulama acil durum hizmeti değildir. Acil durumda 112'nin aranması gerektiği belirtilir.

## 7. Başarı ölçütleri

- En az 15 koleksiyon (gerçekleşen: 16) ve en az 15 ekran (gerçekleşen: 25)
- Dört rolün yetkilerinin güvenlik kurallarıyla sınanması
- Tüm veri ekranlarında Loading, Error ve Empty durumları
- Android emülatöründe ve mümkünse gerçek cihazda çalışma
- Her modül için gereksinim ve prompt dokümanı

## 8. Riskler

| Risk | Önlem |
|---|---|
| Duygu modelinin düşük doğruluğu | Erken deneme, güven oranını gösterme, elle düzeltme |
| Modelin farklı yüz ve ışık koşullarında farklı sonuç vermesi | Farklı koşullarda deneme, sınırlılığı dokümanda belirtme |
| Hassas verinin yetkisiz okunması | Varsayılan ret kuralı ve kural testleri |
| Sürenin iki güne inmesi | Önce temel akışlar, hazır ve bakımlı paketler, elle test listesi |
