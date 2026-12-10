import 'package:xml/xml.dart';

class Currency {
  final String code;
  final String name;
  final int nominal;
  final double value;

  const Currency({
    required this.code,
    required this.name,
    required this.nominal,
    required this.value,

  });

    factory Currency.fromXml(XmlElement element) {
    return Currency(
      code: element.getAttribute('Code')!,
      name: element
      .getElement('Name')!
      .innerText
      .trim()
      .replaceFirst(RegExp(r'^\d+\s*'), ''), //
      nominal: int.parse(element.getElement('Nominal')!.innerText.trim()),
      value: double.parse(element.getElement('Value')!.innerText.trim()),
    );
  }
}