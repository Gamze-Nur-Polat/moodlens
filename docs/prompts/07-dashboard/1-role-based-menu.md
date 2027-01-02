# Prompt 07.1: Yetkiye göre alt menü

- **Gereksinim:** FR-03, FR-15
- **Girdi:** 00-common-rules; 06-role-management/1

## Görev

Alt menüyü kullanıcının yetkilerinden üreten `HomeShell` bileşenini yaz.

## Ekran ve davranış

- Ana sayfa ve Profil herkeste vardır; diğer sekmeler yetkiye bağlıdır.

## İş kuralları

- Açılmış sekmeler `IndexedStack` ile bellekte tutulur, hiç açılmamış sekme kurulmaz.
- Danışman ataması değişince eski paylaşımlar kaldırılır.

## Yetkilendirme

- Yetkisi olmayan sekme hiç oluşturulmaz.

## Çıktı

- `lib/screens/home/home_shell.dart`

## Kontrol

- Sekme değiştirip dönünce liste yeniden yüklenmez.
- Gözlemcide yalnızca Ana sayfa, İstatistik ve Profil görünür (T-13).
