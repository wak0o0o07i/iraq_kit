import '../lib/iraq_kit.dart';

void main() {
  final p = IraqiPhone.tryParse('٠٧٧٠١٢٣٤٥٦٧');
  print('${p?.e164} ${p?.operator.name} ${formatIqd(25000)}');
}
