import 'package:flutter/material.dart';
import 'mekanlar_listesi.dart'; // Liste sayfasına gitmek için kullandım

class AnaGirisSayfasi extends StatelessWidget {
  const AnaGirisSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.teal[900], // Resim yüklenene kadar görünecek renk temama uygun
      body: Stack(
        children: [
          // ARKA PLAN RESMİ (Boztepe)
          Positioned.fill(
            //resmi tüm ekrana yayıyor tüm ekranda arkada görünsün diye
            child: Padding(
              padding: EdgeInsets.only(
                  top:
                      40), // Bu rakamı artırdıkça resim aşağı düşüyor ona göre ayarladım
              child: Opacity(
                opacity:
                    0.6, // şeffaflık kısmım yazılar okunsun diye soluk yaptım
                child: Image.asset(
                  'assets/images/boztepe_asil.jpeg',
                  fit: BoxFit.cover,
                  alignment: Alignment
                      .bottomCenter, // Resmi alta hizalamak için kullandım
                ),
              ),
            ),
          ),

          SafeArea(
            //burada telefondaki bazı kısımlara uyumlu olsun diye pil yerine gelmesin mesela sayfamı bozmasın
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Dikeyde ortalar
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        // ANA BAŞLIK
                        const Text(
                          "KARADENİZİN İNCİSİ VE FINDIĞIN BAŞKENTİ ORDUYA HOŞGELDİNİZ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight
                                .bold, // yazının kalınlığını ayarladım
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 15),

                        // ALT YAZI (İnce font)
                        const Text(
                          "Boztepe'den Yason'a, Ordu'nun her köşesini size tanıtıyoruz. Şehrin gizli kalmış güzelliklerini  keşfedin.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15, // yazının boyutunu ayarladım
                            fontWeight:
                                FontWeight.w300, // Daha ince görünmesi için
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  // HEMEN BAŞLA BUTONU
                  ElevatedButton(
                    //burası da tıklayıp geçmek için bir buton oluşturmak için kullandım
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal[
                          700], //arka plan rengini yapıyoruz ordunun temasına uygun seçtim
                      padding: const EdgeInsets.symmetric(
                          horizontal: 45,
                          vertical:
                              15), //ilk kod sağ ve sol diğer kodumuz ise yukarı aşağı  yönümüz
                    ),
                    onPressed: () {
                      // Navigator ile diğer sayfaya geçiş yapmak için
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            // yeni sayfayı tanımlıcak
                            builder: (context) => const MekanlarListesi()),
                      );
                    },
                    child: const Text(
                      "Hemen Başla",
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
