import 'package:flutter/material.dart';

import 'currency.dart';
import 'currency_service.dart';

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
      home: const CurrencyListPage(),
    );
  }
}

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