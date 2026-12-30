# Modül: İstatistikler

**Amaç:** Kişisel ve anonim duygu dağılımını göstermek. Gereksinimler: FR-09, FR-19.

## Kişisel

- Kaynak: kullanıcının `mood_entries` kayıtları. Dönem: 7, 30 veya 90 gün.
- Gösterilen: kayıt sayısı, ortalama yoğunluk, duygu dağılımı.

## Genel

- Kaynak: `daily_stats`. Kullanıcı kimliği içermez.
- Her yeni kayıtta o günün toplamı ve ilgili duygu 1 artar.
- Sayaç yazılamazsa kullanıcının kaydı etkilenmez.
- Silinen veya düzeltilen kayıt sayaçtan düşülmez; ekran bunu belirtir.
- Kullanıcı sayısı çok azsa anonim toplamlar bile kişiyi ele verebilir. Gerçek kullanımda en az kullanıcı eşiği eklenmelidir.

**Yetki:** Genel istatistik `stats.global.read` ister. **Testler:** T-13, R-04, R-05 ve sayım birim testleri
