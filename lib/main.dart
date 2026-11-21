import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:xml/xml.dart';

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

  Future<void> yukle() async {

    final indi = DateTime.now();
    final gun = indi.day.toString().padLeft(2, '0');
    final ay = indi.month.toString().padLeft(2, '0');
    final tarix = '$gun.$ay.${indi.year}';

    final url = Uri.parse('https://www.cbar.az/currencies/$tarix.xml');
        final response = await http.get(url);
    final document = XmlDocument.parse(utf8.decode(response.bodyBytes));

    final usd = document
        .findAllElements('Valute')
        .firstWhere((element) => element.getAttribute('Code') == 'USD');
    final value = usd.getElement('Value')!.innerText.trim();

    setState(() {
            usdText = '1 USD = $value AZN ($tarix)';
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(usdText),
            ElevatedButton(
              onPressed: yukle,
              child: const Text('yukle'),
            ),
          ],
        ),
        
      ),
    );
  }
}