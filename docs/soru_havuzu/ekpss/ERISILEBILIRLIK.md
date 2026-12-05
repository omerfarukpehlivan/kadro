# E-KPSS Erişilebilirlik Kontrolü (TASK-201)

## Otomatik denetlenenler (2026-12-06)

| Konu | Mobil | Web |
|---|---|---|
| Matematik Türkçe sözle okunur (`docs/parity_fixtures/math_speech.json`) | ✅ | ✅ |
| Şıklar ham LaTeX okumaz | ✅ test | ✅ tarayıcı |
| Dokunulabilir öğelerin etiketi var | ✅ Dersler, Konular, Konu testleri, Soru | ✅ Soru ekranı |
| Büyük yazıda yatay taşma yok | ✅ aynı dört ekran, %200, 360 px | ✅ soru ekranı 320 / 640 px |
| Görme kitapçığında şekilli / görselli soru gelmez | ✅ | ✅ |

Canlıdaki 2.170 matematikli metnin hiçbirinde okunuşa ham LaTeX komutu kalmadı.

**Denetlenmeyenler:** gerçek ekran okuyucuyla dinleme, deneme sonuç ekranı, onboarding / sınav seçimi, istatistik ve yanlış defteri ekranları. E-KPSS kilitli olduğu için web denetimi KPSS B soru ekranında yapıldı (ortak bileşenler).

## Cihazda denenecekler (insan kontrolü)

E-KPSS kilidi açıkken (`TASK-203` hazırlığında yerel derlemeyle) Görme (okuyucu ile) seçimiyle:

- [ ] iPhone VoiceOver: giriş → Dersler → konu → test → 10 soru → sonuç baştan sona tamamlanıyor
- [ ] Android TalkBack: aynı akış
- [ ] Deneme başlatma, süre ve ek süre duyuruluyor; soru paleti kullanılabiliyor
- [ ] Matematik: kesir, kök, üs, küme ve kombinasyon içeren 10 soru dinlendi, anlam anlaşılıyor
- [ ] Süreli denemede geri sayım okumayı bölmüyor
- [ ] Sistem yazı boyutu en büyükte, tüm akışta okunmayan / kesilen metin yok
- [ ] Web: NVDA veya VoiceOver (Safari) ve yalnız klavye ile aynı akış; tarayıcı %200 yakınlaştırma

## Bilinen sınırlar
- Okunuş kuralı bu havuzda geçen LaTeX komutlarını kapsar; yeni komut eklenirse sözlüğe eklenmelidir (bilinmeyen komut atlanır).
- Matematik dışındaki düz yazıda yer alan işaretler (ör. `_ E _ E _`) ekran okuyucuya aynen gider.
- Konu anlatımı şekillerinin sözlü açıklaması yoktur ("Soru şekli" etiketi).
