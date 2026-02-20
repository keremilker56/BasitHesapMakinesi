import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

var sonuc = 0;

class _HomePageState extends State<HomePage> {
  var sayi1 = 0;
  var sayi2 = 0;
  var uyari = "";
  TextEditingController girilenSayi1 = TextEditingController();
  TextEditingController girilenSayi2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Hesap Makinesi",
            style: TextStyle(fontSize: 30, color: Colors.blue),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 31, 84),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                controller: girilenSayi1,
                decoration: InputDecoration(
                  labelText: "Birinci Sayı",
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(255, 43, 255, 0),
                  ),
                  border: OutlineInputBorder(),
                  fillColor: Colors.blue,
                  filled: true,
                  hoverColor: const Color.fromARGB(255, 255, 255, 255),

                ),
                keyboardType: TextInputType.number,

              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                controller: girilenSayi2,
                decoration: InputDecoration(
                  labelText: "İkinci Sayı",
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(255, 43, 255, 0),
                  ),
                  border: OutlineInputBorder(),
                  fillColor: Colors.blue,
                  filled: true,
                  hoverColor: const Color.fromARGB(255, 255, 255, 255),

                
                  
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (girilenSayi1.text.isNotEmpty &&
                          girilenSayi2.text.isNotEmpty) {
                        sayi1 = int.parse(girilenSayi1.text);
                        sayi2 = int.parse(girilenSayi2.text);
                        sonuc = sayi1 + sayi2;
                        uyari = "";
                      } else {
                        sonuc = 0;
                        uyari = "Lütfen iki sayıyı da giriniz!";
                      }
                    });
                  },
                  icon: Icon(Icons.add, size: 50, color: Colors.blue),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (girilenSayi1.text.isNotEmpty &&
                          girilenSayi2.text.isNotEmpty) {
                        sayi1 = int.parse(girilenSayi1.text);
                        sayi2 = int.parse(girilenSayi2.text);
                        sonuc = sayi1 - sayi2;
                        uyari = "";
                      } else {
                        sonuc = 0;
                        uyari = "Lütfen iki sayıyı da giriniz!";
                      }
                    });
                  },
                  icon: Icon(Icons.remove, size: 50, color: Colors.blue),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (girilenSayi1.text.isNotEmpty &&
                          girilenSayi2.text.isNotEmpty) {
                        sayi1 = int.parse(girilenSayi1.text);
                        sayi2 = int.parse(girilenSayi2.text);
                        sonuc = sayi1 * sayi2;
                        uyari = "";
                      } else {
                        sonuc = 0;
                        uyari = "Lütfen iki sayıyı da giriniz!";
                      }
                    });
                  },
                  icon: Icon(Icons.close, size: 50, color: Colors.blue),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              uyari,
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 255, 0, 0),
              ),
            ),
            Text(
              "Sonuç: $sonuc",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 0, 255, 17),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.blueGrey,
    );
  }
}
