# Türk Kültür ve Medeniyetleri Okuma Kaydı (TASK-198)

**Tarih:** 2026-12-05 · **Okuyan:** yapay zekâ ajanı (Claude). Alan uzmanı okuması değildir.

## Kapsam
60 sorunun tamamı okundu (örneklem değil):

| Dosya | Varyant | Soru |
|---|---|---:|
| `01_tarih_turk_kultur_ve_medeniyetleri_standart.md` | standart | 40 |
| `02_tarih_turk_kultur_ve_medeniyetleri_sade.md` | sade | 20 |

Her soruda olgu doğruluğu, tek doğru cevap, açıklama ve çeldirici tuzağının tutarlılığı kontrol edildi. Biçim kuralları `node tools/ekpss/compile_questions.mjs --check` ile geçti.

## Sonuç
Olgu hatası veya birden çok doğru cevap görülmedi; soru metni değiştirilmedi. 60 soru yayına alınabilir bulundu.

## Uzman okumasında bakılabilecek not
- `ekpss-tkm-st-006`: kök Karahanlıları "ilk Müslüman Türk devleti" diye niteler (yerleşik ders kitabı kabulü); şıklarda `Tolunoğulları` da var. Kutadgu Bilig koşulu cevabı tekleştirdiği için değiştirilmedi.

## Yayın
**Canlıda 2026-12-05'te çalıştırıldı ve salt okuma ile doğrulandı** (40 standard + 20 simplified aktif).

`docs/supabase_migrations/27_task198_activate_turk_kultur.sql`. Yerel PostgreSQL'de (PGlite) denendi: eksik veya bozuk satırda hiçbir şey değişmiyor, başarılı çalıştırmada 40 standard + 20 simplified aktif oluyor, tekrar çalıştırma ve yükleme SQL'inin yeniden çalışması sonucu değiştirmiyor. Aktif satırlarla beklenen konu testleri (üç düzeyde aynı): Genel / Görme 4, İşitme-1 / Zihinsel 2, KPSS B 0.
