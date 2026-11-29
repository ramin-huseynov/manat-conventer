import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:xml/xml.dart';
import 'currency.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
      List<Currency> currencies = [];

        bool yuklenir = true;
        bool xeta = false;

        @override
  void initState() {
    super.initState();
    yukle();
  }

    Future<void> yukle() async {
    try {
      final indi = DateTime.now();
      final gun = indi.day.toString().padLeft(2, '0');
      final ay = indi.month.toString().padLeft(2, '0');
      final tarix = '$gun.$ay.${indi.year}';

      final url = Uri.parse('https://www.cbar.az/currencies/$tarix.xml');
      final response = await http.get(url);
      final document = XmlDocument.parse(utf8.decode(response.bodyBytes));

      final xarici = document
          .findAllElements('ValType')
          .firstWhere((element) => element.getAttribute('Type') == 'Xarici valyutalar');

      final List<Currency> yeni = [];

      for (final element in xarici.findElements('Valute')) {
        yeni.add(Currency.fromXml(element));
      }

      setState(() {
        currencies = yeni;
        yuklenir = false;
      });
    } catch (e) {
      setState(() {
        yuklenir = false;
        xeta = true;
      });
    }
  }

 @override
  Widget build(BuildContext context) {
        if (yuklenir) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
        if (xeta) {
      return  Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Melumat yuklenmedi. Internet baglantisini yeniden yoxlayin.'),
              ElevatedButton(
                onPressed: (){
                  setState(() {
                    yuklenir = true;
                    xeta = false;
                  });
                  yukle();
                },
                child: const Text('Yeniden cehd et'),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            
            Expanded(
              child: ListView.builder(
                itemCount: currencies.length,
                itemBuilder: (context, index) {
                  final currency = currencies[index];
                  return ListTile(
                    title: Text(
                      currency.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      '${currency.value} AZN',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}