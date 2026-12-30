# Modül: Danışman Takibi

**Amaç:** Danışmanın kendi danışanlarını izlemesi ve desteklemesi. Gereksinimler: FR-10, FR-11, FR-12, FR-13, FR-18.

**Koleksiyonlar:** `client_assignments`, `counselor_profiles`, `tasks`, `appointments`, `session_notes`, `exercises`

## İş kuralları

- Bir danışanın aynı anda tek danışmanı olur; atamayı admin yapar.
- Danışman yalnızca kendisine atanmış danışana görev, randevu ve not ekler.
- Göreve egzersiz bağlanabilir. Danışan görevin yalnızca tamamlanma durumunu değiştirir.
- Seans notunu yalnızca yazan danışman okur.
- Geçmiş saate randevu verilemez.

## Randevu durumları

```mermaid
stateDiagram-v2
  [*] --> requested : danışan ister
  [*] --> planned : danışman oluşturur
  requested --> planned : danışman onaylar
  planned --> done : danışman tamamlar
  requested --> cancelled
  planned --> cancelled
```

## Ekranlar

Danışanlarım, Danışan ayrıntısı, Görevler, Görev ver/düzenle, Randevular, Danışman profili, Egzersizler, Egzersiz ekle/düzenle

**Yetki:** `clients.read`, `tasks.manage`, `tasks.complete`, `appointments.manage`, `appointments.request`, `session_notes.manage`, `exercises.manage`

**Testler:** T-07, T-09, T-10
