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
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    String usdText = 'Hələ yüklənməyib';
      List<Currency> currencies = [];

  Future<void> yukle() async {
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
      usdText = '${currencies.length} valyuta. Birincisi: ${currencies.first.name}';
    });

    
  }

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(usdText),
            ElevatedButton(
              onPressed: yukle,
              child: const Text('Yüklə'),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: currencies.length,
                itemBuilder: (context, index) {
                  final currency = currencies[index];
                  return ListTile(
                    title: Text(currency.name),
                    trailing: Text('${currency.value} AZN'),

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