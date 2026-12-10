import 'package:flutter/material.dart';

import 'currency.dart';
import 'currency_service.dart';

class CurrencyListPage extends StatefulWidget {
  const CurrencyListPage({super.key});

  @override
  State<CurrencyListPage> createState() => _CurrencyListPageState();
}

class _CurrencyListPageState extends State<CurrencyListPage> {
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
      return Scaffold(
        appBar: AppBar(title: Text('Valyutalar')),
        body: Center(

          child: CircularProgressIndicator(),
        ),
      );
    }

    if (xeta) {
      return Scaffold(
        appBar: AppBar(title: const Text('Valyutalar')),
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
      appBar: AppBar(title: const Text('Valyutalar')),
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
                                        subtitle: Text('${currency.nominal} ${currency.code}'),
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