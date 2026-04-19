import 'package:flutter/material.dart';
import 'detay_sayfasi.dart'; // Dosya adımız bu

class MekanlarListesi extends StatelessWidget {
  const MekanlarListesi({super.key});

  @override
  Widget build(BuildContext context) {
    // İstediğim  tüm mekanların listesini buraya alt alta yazıyorum
    final List<Map<String, String>> mekanlar = [
      {'isim': 'Boztepe ve Teleferik', 'resim': 'assets/images/teleferik.jpeg'},
      {
        'isim': 'Yason Burnu ve Kilisesi',
        'resim':
            'assets/images/yason_dis.jpg' // burdaki kodumuzu resim eklemek için kullanıyoruz
      },
      {
        'isim': 'Perşembe Yaylası',
        'resim': 'assets/images/persembe_yaylasi.jpg'
      },
      {'isim': 'Çiseli Şelalesi', 'resim': 'assets/images/ordu_ciseli.jpeg'},
      {'isim': 'Hoynat Adası', 'resim': 'assets/images/hoynat1.jpeg'},
      {'isim': 'Taşbaşı Kilisesi', 'resim': 'assets/images/tasbasi.jpeg'},
      {
        'isim': 'Sagra Çikolata Fabrika Satış',
        'resim': 'assets/images/sagra.jpg'
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ordu Gezi Rehberi"),
        backgroundColor: Colors.teal[800],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: mekanlar.length, //listede kaç eleman olacak
        itemBuilder: (context, index) {
          // her elemanın nasıl görüneceğini belirtir
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: ClipRRect(
                //köşeleri yuvarlatılmış resimler yapmak için kullandım
                borderRadius: BorderRadius.circular(
                    8), // köşelerin ne kadar yuvarlak olacağı ölçü 8 seçtim
                child: Image.asset(
                  mekanlar[index]['resim']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  // Resim yolu hatalıysa ikon gösterir, uygulama çökmez bu kısım önemliydi
                  errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.location_on,
                      size: 40,
                      color: Colors.teal),
                ),
              ),
              title: Text(
                mekanlar[index]['isim']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                  "Ordu'nun Eşsiz Güzellikleri"), //alt açıklama başlığımız
              trailing: const Icon(Icons.arrow_forward_ios,
                  size:
                      16), //biraz daha sağ tarafta olması için direkt başlıkla aynı yerde olmasın diye
              onTap: () {
                // tıklama veya dokunma olayı olunca olan kısım
                // Navigasyon: Detay sayfasına  geçiyoruz
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetaySayfasi(
                      // hangi sayfanın açılacağını söyler kodumuz
                      mekan_adi: mekanlar[index]['isim']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
