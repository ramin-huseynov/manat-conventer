import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';

import 'currency.dart';

Future<List<Currency>> fetchCurrencies() async {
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

  return yeni;
}
  const manat = Currency(
  code: 'AZN',
  name: 'Azərbaycan manatı',
  nominal: 1,
  value: 1.0,
);