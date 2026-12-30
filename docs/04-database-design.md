# 04 - Veritabanı Tasarımı

Veritabanı: Cloud Firestore. Toplam 16 koleksiyon.

## Koleksiyonlar

| Koleksiyon | Belge kimliği | Alanlar |
|---|---|---|
| users | Auth uid | email, displayName, roleId, isActive, createdAt |
| roles | client, counselor, admin, observer | name, permissions[] |
| client_assignments | danışan uid | clientName, counselorId, counselorName, isActive, assignedAt |
| counselor_profiles | danışman uid | title, specialty, bio |
| consents | kullanıcı uid | accepted, version, acceptedAt |
| audit_logs | otomatik | actorId, action, targetId, createdAt |
| emotion_types | angry, happy, ... | label, emoji, color, order |
| emotion_analyses | otomatik | userId, predictedEmotion, finalEmotion, confidence, scores{}, modelVersion, createdAt |
| mood_entries | otomatik | userId, emotionId, intensity (1-5), source, analysisId, sharedWith, createdAt |
| journal_entries | otomatik | userId, moodEntryId, emotionId, intensity, title, content, sharedWith, createdAt |
| daily_stats | YYYY-AA-GG | total, counts{} |
| tasks | otomatik | clientId, clientName, counselorId, title, description, exerciseId, dueDate, isDone, doneAt, createdAt |
| appointments | otomatik | clientId, clientName, counselorId, counselorName, startsAt, note, status, createdAt |
| session_notes | otomatik | counselorId, clientId, content, createdAt |
| exercises | otomatik | title, description, minutes |
| notifications | otomatik | userId, createdBy, title, body, isRead, createdAt |

## İlişkiler

```mermaid
erDiagram
  roles ||--o{ users : "roleId"
  users ||--|| consents : "uid"
  users ||--o| counselor_profiles : "uid"
  users ||--o| client_assignments : "danışan"
  users ||--o{ client_assignments : "danışman"
  users ||--o{ emotion_analyses : "userId"
  users ||--o{ mood_entries : "userId"
  emotion_types ||--o{ mood_entries : "emotionId"
  emotion_analyses |o--o| mood_entries : "analysisId"
  mood_entries ||--|| journal_entries : "moodEntryId"
  users ||--o{ tasks : "clientId, counselorId"
  exercises |o--o{ tasks : "exerciseId"
  users ||--o{ appointments : "clientId, counselorId"
  users ||--o{ session_notes : "clientId, counselorId"
  users ||--o{ notifications : "userId"
  users ||--o{ audit_logs : "actorId"
```

`daily_stats` bilerek hiçbir kullanıcıya bağlanmaz.

## Tutarlılık kuralları

- Analiz, duygu kaydı ve günlük tek `WriteBatch` ile yazılır: ya hepsi kaydedilir ya hiçbiri.
- Kullanıcı ve onay belgesi birlikte oluşturulur.
- Yönetim işlemi ve denetim kaydı birlikte yazılır.
- `userId`, `clientId`, `counselorId` ve duygu kayıtlarındaki `createdAt` sonradan değiştirilemez.
- Listelerde ek okuma yapmamak için adlar kopyalanır (`clientName`). Kullanıcı adını değiştirirse eski kopyalar güncellenmez.

## CRUD özeti

| Koleksiyon | C | R | U | D |
|---|---|---|---|---|
| journal_entries, mood_entries | Danışan | Sahibi, paylaşılan danışman | Danışan | Danışan |
| tasks | Danışman | Danışan, danışman | Danışman; danışan yalnızca tamamlama | Danışman |
| appointments | Danışan, danışman | Danışan, danışman | Yalnızca durum | Yok, iptal edilir |
| session_notes | Danışman | Danışman | Danışman | Danışman |
| exercises | Admin | Herkes | Admin | Admin |
| users | Kendisi (danışan rolüyle) | Kendisi, admin | Kendi adı; admin rol ve durum | Yok, hesap kapatılır |
