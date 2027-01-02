# Prompt 15.3: Değişiklik sonrası denetim

- **Gereksinim:** NFR-02, NFR-03
- **Girdi:** 00-common-rules; 16-change-request-template

## Görev

Bir değişiklikten sonra nelerin yeniden deneneceğini belirle.

## İş kuralları

- Değişen dosyayı kullanan prompt adımları bu klasördeki tablodan bulunur.
- O adımların Kontrol maddeleri yeniden denenir.
- Yetki değiştiyse R-01 - R-06 yeniden çalıştırılır.

## Çıktı

- `docs/07-test-plan.md`
- `docs/prompts/prompt-log.md`

## Kontrol

- Değişikliğin yapay zekâ isteği ve sonucu prompt-log içinde yazılıdır.
