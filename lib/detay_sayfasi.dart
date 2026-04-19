import 'package:flutter/material.dart';

class DetaySayfasi extends StatelessWidget {
  final String mekan_adi;

  const DetaySayfasi({super.key, required this.mekan_adi});

  @override
  Widget build(BuildContext context) {
    String aciklama = "";
    String resim1 = "";
    String resim2 = "";

    // Mekanlara göre resim ve açıklamalarını bu şekilde yazıyoruz
    if (mekan_adi == 'Boztepe ve Teleferik') {
      resim1 = 'assets/images/boztepe_asil.jpeg';
      resim2 = 'assets/images/teleferik.jpeg';
      aciklama =
          "Ordu'nun seyir terası olan Boztepe, sadece manzarasıyla değil, sunduğu adrenalin dolu aktivitelerle de şehrin cazibe merkezidir. Şehre kuş bakışı bakarken bulutların arasından süzülen yamaç paraşütleri, gökyüzünü rengarenk bir şölene çevirir. Macera severlerin favorisi olan dağ kızağı ise raylar üzerinde hızla ilerlerken hem heyecan hem de eşsiz bir doğa seyri sunar. Teleferik yolculuğu ile başlayan bu serüven, zirvede adrenalini doruklarınıza kadar hissedeceğiniz unutulmaz bir deneyime dönüşür";
    } else if (mekan_adi == 'Yason Burnu ve Kilisesi') {
      resim1 = 'assets/images/yason_dis.jpg';
      resim2 = 'assets/images/yason.jpg';
      aciklama =
          "Perşembe ilçesinde denize doğru bir ok gibi uzanan Yason Burnu, Karadeniz’in en büyüleyici noktalarından biridir. Mitolojide Altın Post'u arayan Argonotların karaya çıktığı yer olarak bilinen bu yarımada, üzerindeki 1869 yapımı tarihi kilisesiyle eşsiz bir atmosfere sahiptir. Karadeniz’de güneşin denizden doğup yine denizden battığı nadir yerlerden biri olması, burayı özellikle fotoğraf tutkunları ve gün batımı severler için vazgeçilmez bir durak haline getirir.";
    } else if (mekan_adi == 'Perşembe Yaylası') {
      resim1 = 'assets/images/persembe_yaylasi.jpg';
      resim2 = 'assets/images/persembe_yaylasi2.jpg';
      aciklama =
          "Mendereslerin eşsiz kıvrımlarını izleyebileceğiniz, doğa ile iç içe bir huzur noktasıdır ,ayrıca yaylanın ortasındaki geniş gölet ve çevresindeki yeşil düzlükler, burayı tam bir huzur noktası yapar. Her yıl düzenlenen geleneksel yayla şenliklerinde yağlı güreşler ve at yarışları gibi kültürel etkinlikler yapılır. Ayrıca göl kenarında yürüyüş yapabilir,göl üzerinde yunuslara binebilir, meşhur Aybastı kuzusu etinin tadına bakabilirsiniz.";
    } else if (mekan_adi == 'Çiseli Şelalesi') {
      // EKLEDİĞİMİZ KISIM BURASI
      resim1 = 'assets/images/ordu_ciseli.jpeg';
      resim2 =
          'assets/images/şelale.jpg'; // İkinci resim olarak elindekilerden birini koydum
      aciklama =
          "Aybastı ilçesinde bulunan Çiseli Şelalesi, Ordu'nun gizli kalmış doğa harikalarından biridir. Orman içindeki huzurlu atmosferi ve serin sularıyla özellikle yaz aylarında doğa yürüyüşçülerinin ve piknikçilerin vazgeçilmez rotasıdır.";
    } else if (mekan_adi == 'Taşbaşı Kilisesi') {
      resim1 = 'assets/images/tasbasi.jpeg';
      resim2 = 'assets/images/tasbasi2.jpg';
      aciklama =
          "Ordu şehir merkezinde, denize hakim bir noktada yükselen Taşbaşı Kilisesi, 1853 yılında inşa edilmiş büyüleyici bir yapıdır. Rumlar tarafından yapılan bu tarihi kilise, kesme taş işçiliği ve etkileyici mimarisiyle şehrin en önemli kültürel miraslarından biri kabul edilir. Günümüzde kültür merkezi ve sergi salonu olarak kullanılan yapı, yüksek tavanlı iç mekanı ve huzurlu bahçesiyle ziyaretçilerini geçmişe doğru bir yolculuğuna çıkarır.";
    } else if (mekan_adi == 'Sagra Çikolata Fabrika Satış') {
      resim1 = 'assets/images/sagra.jpg';
      resim2 = 'assets/images/sagra2.jpg';
      aciklama =
          "Ordu denilince akla gelen ilk lezzet olan fındığın çikolatayla buluştuğu en köklü adres Sagra'dır. Şehir girişinde bulunan fabrika satış mağazası, taze fındık kokusuyla ziyaretçilerini karşılar. Dünyaca ünlü Tadelle ve Sarelle gibi markaların doğduğu bu merkezde, musluklardan akan taze çikolatayı tadabilir ve Ordu'nun en kaliteli fındık ürünlerini bulabilirsiniz. Şehrin gastronomi kültürünün en tatlı duraklarından biri olan bu tesis, hem yerli hem de yabancı turistlerin uğrak noktasıdır.";
    } else if (mekan_adi == 'Hoynat Adası') {
      resim1 = 'assets/images/hoynat2.jpeg';
      resim2 = 'assets/images/hoynat1.jpeg';
      aciklama =
          "Hoynat Adası, Ordu'nun Perşembe kıyılarında yükselen büyüleyici bir doğa harikasıdır. Özellikle tepeli karabatakların ülkemizdeki tek üreme alanı olmasıyla ekolojik bir öneme sahiptir. Tarihi kalıntıları ve el değmemiş yapısıyla Ordu gezi rehberinin en önemli duraklarından biri olan ada, yol kenarındaki seyir teraslarından izlenebilmektedir.";
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(mekan_adi),
        backgroundColor: Colors.teal[800],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        // Ekran küçükse veya yazı uzunsa aşağı kaysın diye
        child: Column(
          children: [
            const SizedBox(height: 20), // En üstten biraz pay bıraktık
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  // Sol taraftaki dikey uzun resim
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        resim1,
                        height:
                            450, // Boyu 350'den 450'ye çıkardım, daha uzun duracak
                        fit: BoxFit.cover, // Kutuyu tam doldurması için
                        alignment: const Alignment(0,
                            0.3), //resmin içte boyutunu ayarlamak içşn kullandım
                      ),
                    ),
                  ),
                  const SizedBox(width: 10), // İki resim arası boşluk
                  // Sağ taraftaki dikey uzun resim için bu kodlarım ikili yaptığım için ayrı ayrı
                  Expanded(
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(15), //köşeleri yumşattım
                      child: Image.asset(
                        resim2,
                        height: 450, // Boyu solla aynı yaptık
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, 0.2),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
                height: 60), // Yazıyı fotoğraflardan iyice aşağı ittik
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                aciklama,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  height:
                      1.6, // Satırlar arası ferah dursun diye yüksekliği açık yaptım
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 30), // Sayfanın en altında biraz boşluk
          ],
        ),
      ),
    );
  }
}
