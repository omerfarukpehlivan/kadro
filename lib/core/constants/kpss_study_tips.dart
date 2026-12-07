/// Her ekran ve ders için sunulan kısa KPSS sınav ve çalışma notları kategorileri.
///
/// Web/Angular karşılığı: `StudyTipCategory` enum ve yardımcı içerik deposu.
enum StudyTipCategory {
  home,
  victory,
  mistakes,
  pro,
  history,
  geography,
  citizenship,
  current,
  practice,
  exams,
  stats,
  streak,
}

/// KPSS Lisans Genel Kültür sınav formatı ve ders ağırlıklarına dair kısa notlar.
extension StudyTipCategoryExtension on StudyTipCategory {
  String get sheetTitle {
    switch (this) {
      case StudyTipCategory.home:
        return 'KPSS Genel Kültür Özeti';
      case StudyTipCategory.victory:
        return 'Puan ve Karne Notları';
      case StudyTipCategory.mistakes:
        return 'Yanlış Defteri Çalışma Düzeni';
      case StudyTipCategory.pro:
        return 'Sınavist PRO Kapsamı';
      case StudyTipCategory.history:
        return 'Tarih Ders Dağılımı';
      case StudyTipCategory.geography:
        return 'Coğrafya Ders Dağılımı';
      case StudyTipCategory.citizenship:
        return 'Vatandaşlık Ders Dağılımı';
      case StudyTipCategory.current:
        return 'Güncel Bilgiler Kapsamı';
      case StudyTipCategory.practice:
        return 'Çalışma Modları';
      case StudyTipCategory.exams:
        return 'Deneme Sınavı Kuralları';
      case StudyTipCategory.stats:
        return 'İstatistik ve Ölçme';
      case StudyTipCategory.streak:
        return 'Günlük Çalışma Düzeni';
    }
  }

  List<String> get tips {
    switch (this) {
      case StudyTipCategory.home:
        return const [
          'KPSS Genel Kültür testinde toplam 60 soru sorulur (Tarih 27, Coğrafya 18, Vatandaşlık 9, Güncel Bilgiler 6) ve 65 dakika süre verilir.',
          'Net hesabında 4 yanlış 1 doğruyu götürür. Emin olmadığınız soruları boş bırakmak toplam netinizi korur.',
          'Ana sayfadaki çalışma planlayıcısı ve hedef sınav geri sayımıyla günlük soru hedeflerinizi takip edebilirsiniz.',
          'Pratik sekmesinden konu testi, bilgi kartları, yanlış defteri ve hızlı doğru/yanlış alıştırmalarına erişebilirsiniz.',
        ];
      case StudyTipCategory.victory:
        return const [
          'Bu ekranda çözdüğünüz testin doğru, yanlış, boş sayılarını ve 4 yanlış 1 doğru kuralına göre hesaplanan netinizi görürsünüz.',
          'Testte yanlış yaptığınız sorular otomatik olarak Yanlış Defteri listesine eklenir; dilediğinizde oradan tekrar çözebilirsiniz.',
          'Paylaş butonu ile sonucunuzu sade özet kartı biçiminde kopyalayıp paylaşabilirsiniz.',
          'Tamamladığınız her test çalışma istatistiklerine ve haftalık sıralamaya işlenir.',
        ];
      case StudyTipCategory.mistakes:
        return const [
          'Testlerde yanlış işaretlediğiniz her soru otomatik olarak bu havuza kaydedilir.',
          'Yanlış defterindeki bir soruyu tekrar çözdüğünüzde doğru yaparsanız soru listeden otomatik olarak çıkar.',
          'Üstteki ders filtrelerinden yalnızca Tarih, Coğrafya, Vatandaşlık veya Güncel Bilgiler yanlışlarını ayırıp çözebilirsiniz.',
          'Çözüm açıklamalarındaki ÖSYM Çeldirici Tuzağı bölümü, adayların en sık düştüğü yanıltıcı şıkkı gösterir.',
        ];
      case StudyTipCategory.pro:
        return const [
          'Sınavist PRO günlük 30 soru sınırını kaldırarak tüm ders ve denemelerde sınırsız çözüm imkânı sunar.',
          'Çevrimdışı indirme ile konu testlerini ve denemeleri internetsiz ortamlarda çözebilirsiniz.',
          'Reklamsız akışta kesintisiz odaklanma ve detaylı çeldirici analizleri açılır.',
          'Bulut eşitleme ile tüm test geçmişiniz ve yanlış defteriniz hesabınızla güvende kalır.',
        ];
      case StudyTipCategory.history:
        return const [
          'Genel Kültür testindeki 60 sorunun 27\'si (%45) Tarih dersinden gelir; sınavın en yüksek ağırlıklı dersidir.',
          'İlk bölümde İslamiyet Öncesi (1-2 soru), İlk Türk-İslam Devletleri (1-2 soru) ve Osmanlı Tarihi (9-11 soru) yer alır.',
          'İkinci bölümde Kurtuluş Savaşı ile Atatürk İlke ve İnkılapları (~12 soru) ve Çağdaş Dünya Tarihi (3 soru) bulunur.',
          'Tarih bölümü 7 ana üniteye ve kolaydan zora sıralanmış 10\'ar soruluk testlere ayrılmıştır.',
        ];
      case StudyTipCategory.geography:
        return const [
          'Genel Kültür testindeki 60 sorunun 18\'i (%30) Coğrafya dersinden sorulur.',
          'Türkiye\'nin Coğrafi Konumu, Yer Şekilleri, İklimi ve Su-Toprak-Bitki varlığı (~7-8 soru) fiziki bölümü oluşturur.',
          'Türkiye\'de Nüfus ve Yerleşme (~3 soru) ile Tarım, Hayvancılık, Madenler, Sanayi ve Ulaşım (~7-8 soru) beşeri-ekonomik konuları kapsar.',
          'Tüm konulardaki testleri tamamladığınızda ders ilerlemeniz eksiksiz olarak işaretlenir.',
        ];
      case StudyTipCategory.citizenship:
        return const [
          'Genel Kültür testindeki 60 sorunun 9\'u (%15) Vatandaşlık ve Anayasa bilgisinden gelir.',
          'Temel Hukuk Kavramları (2-3 soru), 1982 Anayasası, Temel Haklar, Yasama, Yürütme ve Yargı (4-5 soru) ana başlıklardır.',
          'Son 2-3 soru İdare Hukuku (Merkezi/Yerinden Yönetim ve Devlet Memurluğu) konularından çıkar.',
          'Karıştırdığınız hukuki kavramları Pratik sekmesindeki bilgi kartlarıyla hızlıca tekrar edebilirsiniz.',
        ];
      case StudyTipCategory.current:
        return const [
          'Genel Kültür testinin son 6 sorusu (%10) Güncel Bilgiler ve sosyoekonomik gelişmelerden oluşur.',
          'Türkiye ve dünya gündemi, uluslararası kuruluşlar (BM, NATO, Türk Devletleri Teşkilatı) ve önemli zirveler sorulur.',
          'Kültür, sanat, edebiyat, bilim-teknoloji hamleleri, UNESCO Miras Listesi ve spor başarıları da kapsam içindedir.',
          'Güncel Bilgiler 6 alt başlığa ayrılır; hızlı tekrar için bilgi kartlarını kullanabilirsiniz.',
        ];
      case StudyTipCategory.practice:
        return const [
          'Bu ekranda klasik test dışında bilgi kartları, kavram eşleştirme, harita atölyesi ve hızlı tekrar modlarına ulaşabilirsiniz.',
          'Bilgi kartları ve kavram eşleştirme tahtası özellikle tarih ve anayasa terimlerini pekiştirir.',
          '60 Saniyede Doğru / Yanlış ile hız kazanabilir, ÖSYM Çeldirici Avı ile sık düşülen tuzakları görebilirsiniz.',
          'KPSS Puan Hesaplama aracıyla farklı sınav türleri için tahmini net ve puanınızı anında hesaplayabilirsiniz.',
        ];
      case StudyTipCategory.exams:
        return const [
          'Gerçek KPSS Genel Kültür oturumunda 60 soru (27 Tarih, 18 Coğrafya, 9 Vatandaşlık, 6 Güncel) için 65 dakika verilir.',
          'Süreli deneme başlatıldığında üstte geri sayım çalışır; bitimde 4 yanlış 1 doğru düşülerek net hesaplanır.',
          'Tam 65 dakikalık deneme dışında 40 dakikalık kamp ve 15 dakikalık kısa mola denemeleri de çözebilirsiniz.',
          'Tamamlanan denemelerin üzerinde son yaptığınız net değeri gösterilir.',
        ];
      case StudyTipCategory.stats:
        return const [
          'Bu ekranda çözdüğünüz tüm soruların ders bazlı doğruluk oranlarını ve soru başına ortalama sürenizi görürsünüz.',
          'Başarı oranına göre dersleriniz Kritik (<%50), Gelişiyor (%50-79) ve Usta (%80+) olarak gruplanır.',
          'Çözülen Testler Arşivi bölümünden geçmiş oturumlarınızın doğru, yanlış ve net dökümünü açabilirsiniz.',
          'Topladığınız çalışma puanlarıyla haftalık lig sıralamasındaki yerinizi takip edebilirsiniz.',
        ];
      case StudyTipCategory.streak:
        return const [
          'Her gün en az 1 soru çözdüğünüzde günlük çalışma seriniz kesintisiz devam eder.',
          'Profil ekranından günlük soru hedefinizi (30, 50 veya 100 soru) çalışma temponuza göre değiştirebilirsiniz.',
          'Ana sayfadaki hatırlatıcılar o gün kalan soru sayınızı ve bekleyen çalışma görevlerini özetler.',
          'En çok yanlış yaptığınız ders otomatik belirlenir ve ana sayfada 10 soruluk güçlendirme testi önerilir.',
        ];
    }
  }

  /// Verilen KPSS ders adına göre uygun çalışma notunu seçer.
  static StudyTipCategory fromLesson(String? lesson) {
    final normalized = (lesson ?? '').toLowerCase().trim();
    if (normalized.contains('tarih')) return StudyTipCategory.history;
    if (normalized.contains('coğrafya') || normalized.contains('cografya')) {
      return StudyTipCategory.geography;
    }
    if (normalized.contains('vatandaşlık') ||
        normalized.contains('vatandaslik')) {
      return StudyTipCategory.citizenship;
    }
    if (normalized.contains('güncel') || normalized.contains('guncel')) {
      return StudyTipCategory.current;
    }
    return StudyTipCategory.home;
  }
}
