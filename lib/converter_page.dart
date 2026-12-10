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
  Currency? birinci;
  Currency? ikinci;
  final TextEditingController mebleg = TextEditingController();
  String netice = '';

  @override
  void initState() {
    super.initState();
    yukle();
  }

  void cevir() {
    final secilenBirinci = birinci;
    final secilenIkinci = ikinci;
    final yazilan = double.tryParse(mebleg.text.replaceAll(',', '.'));

    if (secilenBirinci == null || secilenIkinci == null) {
      setState(() {
        netice = 'Hər iki valyutanı seçin';
      });
      return;
    }

    if (yazilan == null) {
      setState(() {
        netice = 'Düzgün məbləğ yazın';
      });
      return;
    }

    final manatla = yazilan * secilenBirinci.value / secilenBirinci.nominal;
    final hedef = manatla / (secilenIkinci.value / secilenIkinci.nominal);

    setState(() {
      netice = '${hedef.toStringAsFixed(2)} ${secilenIkinci.code}';
    });
  }

  @override
  void dispose() {
    mebleg.dispose();
    super.dispose();
  }

  Future<void> yukle() async {
    try {
      final yeni = await fetchCurrencies();
      yeni.insert(0, manat);

      setState(() {
        currencies = yeni;
        birinci = yeni.firstWhere((currency) => currency.code == 'USD');
        ikinci = manat;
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
        appBar: AppBar(title: Text('Konvertor')),
        body: Center(child: CircularProgressIndicator()),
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
      appBar: AppBar(
        title: const Text('Konvertor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CurrencyListPage(),
                ),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButton<Currency>(
                value: birinci,
                hint: const Text('Hansı valyutadan'),
                items: [
                  for (final currency in currencies)
                    DropdownMenuItem(
                      value: currency,
                      child: Text(currency.name),
                    ),
                ],
                onChanged: (secilen) {
                  setState(() {
                    birinci = secilen;
                  });
                },
              ),
              const SizedBox(height: 16),
              IconButton(
                icon: const Icon(Icons.swap_vert),
                onPressed: () {
                  setState(() {
                    final muveqqeti = birinci;
                    birinci = ikinci;
                    ikinci = muveqqeti;
                  });
                },
              ),
              DropdownButton<Currency>(
                value: ikinci,
                hint: const Text('Hansı valyutaya'),
                items: [
                  for (final currency in currencies)
                    DropdownMenuItem(
                      value: currency,
                      child: Text(currency.name),
                    ),
                ],
                onChanged: (secilen) {
                  setState(() {
                    ikinci = secilen;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: mebleg,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),

                decoration: const InputDecoration(
                  labelText: 'Məbləğ',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: cevir,
                child: const Text('Çevir', style: TextStyle(fontSize: 25)),
              ),
              const SizedBox(height: 40),
              Text(
                netice,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
