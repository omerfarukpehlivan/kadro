/// Kadro: KPSS Hazırlık Uygulaması Hukuki & Yasal Metinler.
///
/// Google Play Store, KVKK (6698 sayılı kanun) ve GDPR uyumluluğu için
/// gerekli olan resmi aydınlatma metinlerini, kullanım koşullarını ve telif beyanlarını içerir.
class LegalDocuments {
  LegalDocuments._();

  /// Resmi destek ve veri sorumlusu e-postası.
  static const String contactEmail = 'destek@kadro.app';

  /// Google Play Console'a girilecek resmi web gizlilik sayfası.
  static const String privacyPolicyUrl = 'https://kadro.app/gizlilik';

  /// Google Play Account Deletion kuralı için dış web silme talep linki.
  static const String accountDeletionUrl = 'https://kadro.app/hesap-silme';

  /// ÖSYM ve kamu kurumları telif & bağımsızlık kısa sorumluluk reddi.
  static const String shortOsymDisclaimer =
      'Kadro bağımsız bir KPSS hazırlık platformudur. ÖSYM, MEB veya herhangi bir '
      'resmi devlet kurumu ile doğrudan veya dolaylı bir bağı bulunmamaktadır. '
      'Sorularımız ÖSYM telif hakkına tabi çıkmış sorular değil; sınav formatına '
      'birebir uyumlu özgün sorulardır.';

  /// 6698 Sayılı KVKK Aydınlatma Metni & Gizlilik Politikası Başlığı.
  static const String privacyTitle =
      'Gizlilik Politikası & KVKK Aydınlatma Metni';

  /// 6698 Sayılı KVKK Aydınlatma Metni & Gizlilik Politikası Tam Metni.
  static const String privacyBody =
      '''
SON GÜNCELLEME: 29 KASIM 2026

1. VERİ SORUMLUSU
6698 sayılı Kişisel Verilerin Korunması Kanunu ("KVKK") ve ilgili mevzuat kapsamında, Kadro mobil uygulaması (Android) ve Kadro Web çalışma stüdyosu nezdinde kişisel verileriniz veri sorumlusu sıfatıyla Kadro Geliştirici Ekibi tarafından aşağıda açıklanan çerçevede işlenmektedir.

2. TOPLANAN KİŞİSEL VERİLER
Platformumuz asgari veri prensibi doğrultusunda yalnızca eğitiminizi kişiselleştirmek ve ilerlemenizi senkronize etmek için gereken verileri işler:
• Kimlik & İletişim Bilgileri: Hesap açarken paylaştığınız e-posta adresi veya kullanıcı adı, görünen ad ve şifrelenmiş kimlik belirteci (Auth UUID). Google ile giriş yaparsanız Google'ın paylaştığı ad ve e-posta adresi.
• Akademik & Kullanım Verileri: Çözülen test ve deneme oturumları, doğru/yanlış/boş sayıları, konu bazlı ustalık yüzdeleri, Yanlış Defteri kayıtları, günlük seriler, hedef puan ve çalışma süresi tercihleri.
• Satın Alma Bilgileri: Kadro PRO abonelik durumu, plan türü ve satın alma geçmişi. Kart ve ödeme bilgileriniz Google Play tarafından işlenir; bize ulaşmaz.
• Reklam Verileri (yalnızca mobil uygulama): Ödüllü reklam gösterimi için cihazın reklam kimliği ve reklam etkileşimleri. Kişiselleştirilmiş reklam yalnızca rıza verirseniz kullanılır.
• Cihaz & Hata Verileri (yalnızca mobil uygulama): İşletim sistemi ve uygulama sürümü ile uygulama çökerse oluşan teknik hata kayıtları.
• Misafir Modu Yerel Verileri: Oturum açılmadan çözülen testler, günlük kota ve pratik tercihleri yalnızca cihazınızda (mobilde uygulama depolaması, web'de tarayıcının localStorage alanı) saklanır.

3. KİŞİSEL VERİLERİN İŞLENME AMAÇLARI
Kişisel verileriniz aşağıdaki amaçlarla işlenmektedir:
• Mobil ve Web cihazlar arasında kesintisiz veri senkronizasyonu sağlamak.
• Hedef sınav kapsamınıza uygun net karnesi, konu ustalık analizi ve günlük çalışma programı üretmek.
• Kadro PRO abonelik haklarının tanımlanmasını ve doğrulanmasını sağlamak.
• Ücretsiz kullanıcılara ödüllü reklam karşılığında ek soru hakkı sunmak.
• Uygulama hatalarını tespit edip düzeltmek, platform güvenliğini korumak, hile ve otomatik veri kazıma (scraping) girişimlerini önlemek.

4. ÜÇÜNCÜ TARAF HİZMETLER
Kişisel verileriniz hiçbir koşulda ticari amaçla satılmaz veya kiralanmaz. Platformun çalışması için aşağıdaki hizmet sağlayıcılardan yararlanılır:
• Supabase: Veri tabanı, kimlik doğrulama ve bulut depolama altyapısı (PostgreSQL Row Level Security politikaları ile korunur).
• Google (Google ile Giriş): İsteğe bağlı olarak Google hesabınızla oturum açmanız.
• Google Play Faturalandırma ve RevenueCat: Mobil uygulama içi Kadro PRO satın alma, abonelik yönetimi ve abonelik doğrulaması.
• Google AdMob: Mobil uygulamada ödüllü reklam gösterimi. Avrupa Ekonomik Alanı gibi rıza gereken bölgelerde ilk açılışta rıza formu gösterilir; tercihinizi Profil > Hukuki & Gizlilik > Reklam tercihlerini değiştir adımından değiştirebilirsiniz.
• Sentry: Mobil uygulama çökmelerini ve teknik hataları tespit etmek için hata kayıtları.

5. YURT DIŞINA VERİ AKTARIMI
Yukarıdaki hizmet sağlayıcıların sunucuları Türkiye dışında (Avrupa Birliği ve Amerika Birleşik Devletleri) bulunabilir. Bu nedenle kişisel verileriniz, KVKK'nın 9. maddesinde öngörülen şartlar çerçevesinde ve yalnızca bu metinde sayılan amaçlarla yurt dışına aktarılabilir.

6. VERİ GÜVENLİĞİ, SAKLAMA SÜRESİ VE HESAP SİLME
Tüm bağlantılar SSL/TLS şifreleme ve veri tabanı düzeyinde RLS politikaları ile korunur. Hesabınız aktif olduğu sürece verileriniz saklanır. Hesabınızı ve tüm sınav geçmişinizi mobil uygulamada Profil > Hukuki & Gizlilik > Hesabımı ve Verilerimi Sil adımından, web'de Profil sayfasından veya $accountDeletionUrl sayfasından kalıcı olarak silebilirsiniz.

7. KVKK MADDE 11 KAPSAMINDAKİ HAKLARINIZ
KVKK Madde 11 uyarınca veri sorumlusuna başvurarak verilerinizin işlenip işlenmediğini öğrenme, bilgi talep etme, işlenme amacını öğrenme, aktarıldığı üçüncü kişileri bilme, düzeltilmesini veya silinmesini isteme ve kanuna aykırı işleme nedeniyle zararın giderilmesini talep etme haklarına sahipsiniz.

8. İLETİŞİM
Her türlü talep ve sorunuz için $contactEmail adresinden bize ulaşabilirsiniz. Başvurularınız en geç 30 gün içinde ücretsiz sonuçlandırılır.
''';

  /// Kullanım Koşulları & Sözleşme Başlığı.
  static const String termsTitle = 'Kullanım Koşulları & Lisans Sözleşmesi';

  /// Kullanım Koşulları & Sözleşme Tam Metni.
  static const String termsBody =
      '''
SON GÜNCELLEME: 9 KASIM 2026

Lütfen Kadro mobil uygulamasını kullanmadan önce bu Kullanım Koşullarını dikkatlice okuyunuz. Uygulamayı indirerek veya kullanarak bu şartları kabul etmiş sayılırsınız.

1. HİZMETİN KAPSAMI
Kadro, KPSS B Grubu Genel Yetenek ve Genel Kültür (Türkçe, Matematik & Geometri, Tarih, Coğrafya, Vatandaşlık, Güncel Bilgiler) sınavına hazırlanan adaylar için özgün soru bankası, deneme sınavları, akıllı çalışma planlayıcı ve pedagojik analiz araçları sunan bir mobil eğitim yazılımıdır.

2. RESMİ KURUM BAĞIMSIZLIĞI VE ÖSYM SORUMLULUK REDDİ
• Kadro bağımsız bir özel eğitim girişimidir; ÖSYM (Ölçme, Seçme ve Yerleştirme Merkezi), MEB veya T.C. resmi kurumları ile hiçbir kurumsal, idari veya ticari bağlantısı yoktur.
• Uygulamadaki sorular ÖSYM'nin geçmiş yıllarda yaptığı telifli sınav sorularının kopyası veya aktarımı DEĞİLDİR. Tamamı alanında uzman eğitmenlerce ÖSYM soru formatı ve kazanımlarına uyumlu olarak hazırlanmış özgün sorulardır.
• Uygulama, kullanıcının KPSS'de belirli bir puan alacağını veya atanacağını garanti etmez; çalışma aracı niteliğindedir.

3. FİKRİ MÜLKİYET HAKLARI
Uygulama arayüzü, grafikler, yazılım kodları, Tuğrul maskot tasarımları, veritabanı, UWorld modeli "ÖSYM Çeldirici Tuzağı" analizleri ve özgün soru metinleri Kadro'nun telif hakkı koruması altındadır. Yazılı izin olmaksızın kopyalanamaz, çoğaltılamaz, kazınamaz (scrape edilemez) veya ticari amaçla satılamaz.

4. HESAP GÜVENLİĞİ VE KULLANIM KURALLARI
• Kullanıcı, hesap giriş bilgilerini üçüncü kişilerle paylaşmamakla yükümlüdür.
• Uygulama güvenliğini bozmaya yönelik tersine mühendislik (reverse engineering), otomatik bot/scraping sorguları veya sunucuya aşırı yük bindirme girişimleri tespit edildiğinde hesap feshedilebilir.

5. KADRO PRO ABONELİK VE ÜCRETLENDİRME ŞARTLARI
• Kadro, günlük 30 soru hakkı içeren ücretsiz bir temel sürüm ile sınırsız soru ve gelişmiş analitik sunan "Kadro PRO" abonelik seçeneğine sahiptir.
• Satın alma işlemleri Google Play Store üzerinden gerçekleştirilir ve Google Play Satış Koşullarına tabidir.
• Abonelikler, dönem bitiminden en az 24 saat önce iptal edilmediği sürece otomatik olarak yenilenir. Aboneliğinizi dilediğiniz an Google Play Store > Abonelikler menüsünden iptal edebilirsiniz.
• İade talepleri Google Play İade Politikaları çerçevesinde değerlendirilir.

6. HESAP VE VERİ SİLME
Kullanıcı dilediği an uygulama içi Profil > Hukuki & Gizlilik > Hesabımı ve Verilerimi Sil adımıyla veya $accountDeletionUrl adresinden hesabını ve tüm sınav geçmişini geri alınamaz şekilde kalıcı olarak silebilir.

7. DEĞİŞİKLİKLER VE YÜRÜRLÜK
Kadro, mevzuat değişiklikleri veya yeni özellikler doğrultusunda bu koşulları güncelleme hakkını saklı tutar. Değişiklikler uygulama içinde yayınlandığı tarihte yürürlüğe girer.
''';
}
