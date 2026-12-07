import 'package:flutter/material.dart';

import 'currency.dart';
import 'currency_list_page.dart';
import 'currency_service.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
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
      final yeni = await fetchCurrencies();
      yeni.insert(0, manat);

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
      return  Scaffold(
        appBar: AppBar(title: Text('Konvertor')),
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (xeta) {
      return Scaffold(
        appBar: AppBar(title: const Text('Konvertor')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Məlumat yüklənmədi. İnternet bağlantısını yoxlayın.'),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    yuklenir = true;
                    xeta = false;
                  });
                  yukle();
                },
                child: const Text('Yenidən cəhd et'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Konvertor')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${currencies.length} valyuta yükləndi'),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CurrencyListPage()),
                );
              },
              child: const Text('Valyuta siyahısı'),
            ),
          ],
        ),
      ),
    );
  }
}