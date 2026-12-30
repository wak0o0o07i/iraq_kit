// Run: dart test/iraq_kit_test.dart
import '../lib/iraq_kit.dart';

void check(bool ok, String name) {
  if (!ok) throw StateError('FAIL: $name');
}

void main() {
  for (final s in [
    '07701234567',
    '+964 770 123 4567',
    '009647701234567',
    '7701234567',
    '٠٧٧٠١٢٣٤٥٦٧',
    '0770-123-4567',
  ]) {
    check(IraqiPhone.tryParse(s)?.e164 == '+9647701234567', s);
  }
  check(
    IraqiPhone.tryParse('07801234567')!.operator == IraqiOperator.zain,
    'zain',
  );
  check(
    IraqiPhone.tryParse('07501234567')!.operator == IraqiOperator.korek,
    'korek',
  );
  for (final s in ['', '0770123456', '077012345678', '06701234567', 'abc']) {
    check(IraqiPhone.tryParse(s) == null, 'reject $s');
  }
  check(formatIqd(0) == '0 د.ع', 'zero');
  check(formatIqd(1250000) == '1,250,000 د.ع', 'million');
  check(formatIqd(-5000, symbol: '') == '-5,000', 'negative');
  check(iraqiGovernorates.length == 19, 'count');
  check(iraqiGovernorates.map((g) => g.ar).toSet().length == 19, 'unique');
  print('OK');
}
