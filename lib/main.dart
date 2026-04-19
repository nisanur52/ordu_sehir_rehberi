import 'package:flutter/material.dart';
import 'ana_giris_sayfasi.dart';

void main() {
  // burasını uygulamayı çalıştırmak ve gezginordu kısmını ekrana getir demek için kullandım
  runApp(const GezginOrduApp());
}

class GezginOrduApp extends StatelessWidget {
  const GezginOrduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // genel temayı ayarlamak ve başlığı yazmak için kullandım
      debugShowCheckedModeBanner: false,
      title: 'Ordu Tanıtım Rehberi', // burası başlık kısmım
      theme: ThemeData(primarySwatch: Colors.teal), // temayı rengimizi seçtim
      home:
          const AnaGirisSayfasi(), // uygulama çalıştığında karşımıza gelecek kısım
    );
  }
}
