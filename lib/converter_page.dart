import 'package:flutter/material.dart';
import 'currency_list_page.dart';

class ConverterPage extends StatelessWidget {
  const ConverterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Konvertor')),
      body:  Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CurrencyListPage()),
            );
          },
          child: const Text('Valyuta Siyahisi'),
        ),
      ),
    );
  }

}