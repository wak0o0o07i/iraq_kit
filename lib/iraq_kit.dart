/// Small helpers for apps used in Iraq.
library;

/// Converts Arabic-Indic and Persian digits to ASCII digits.
String toWesternDigits(String input) => String.fromCharCodes(
      input.runes.map((c) {
        if (c >= 0x0660 && c <= 0x0669) return c - 0x0660 + 0x30;
        if (c >= 0x06F0 && c <= 0x06F9) return c - 0x06F0 + 0x30;
        return c;
      }),
    );

/// Operator guessed from the prefix. A ported number may differ.
enum IraqiOperator { asiacell, zain, korek, unknown }

class IraqiPhone {
  const IraqiPhone._(this.local, this.operator);

  /// Local form, e.g. 07701234567.
  final String local;
  final IraqiOperator operator;

  /// International form, e.g. +9647701234567.
  String get e164 => '+964${local.substring(1)}';

  /// Returns null when [input] is not an Iraqi mobile number.
  static IraqiPhone? tryParse(String input) {
    var s = toWesternDigits(input).replaceAll(RegExp(r'[\s\-()]'), '');
    final m = RegExp(r'^(?:\+964|00964|964|0)?(7[0-9]{9})$').firstMatch(s);
    if (m == null) return null;
    s = '0${m[1]}';
    final op = switch (s.substring(0, 3)) {
      '077' => IraqiOperator.asiacell,
      '078' || '079' => IraqiOperator.zain,
      '075' => IraqiOperator.korek,
      _ => IraqiOperator.unknown,
    };
    return IraqiPhone._(s, op);
  }
}

/// Formats whole dinars, e.g. 1,250,000 د.ع
String formatIqd(int amount, {String symbol = 'د.ع'}) {
  final digits = amount.abs().toString();
  final out = StringBuffer(amount < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  return symbol.isEmpty ? out.toString() : '$out $symbol';
}

class Governorate {
  const Governorate(this.ar, this.en);
  final String ar, en;
}

const iraqiGovernorates = <Governorate>[
  Governorate('بغداد', 'Baghdad'),
  Governorate('البصرة', 'Basra'),
  Governorate('نينوى', 'Nineveh'),
  Governorate('أربيل', 'Erbil'),
  Governorate('السليمانية', 'Sulaymaniyah'),
  Governorate('دهوك', 'Duhok'),
  Governorate('حلبجة', 'Halabja'),
  Governorate('كركوك', 'Kirkuk'),
  Governorate('الأنبار', 'Anbar'),
  Governorate('بابل', 'Babil'),
  Governorate('كربلاء', 'Karbala'),
  Governorate('النجف', 'Najaf'),
  Governorate('القادسية', 'Al-Qadisiyah'),
  Governorate('المثنى', 'Muthanna'),
  Governorate('ذي قار', 'Dhi Qar'),
  Governorate('ميسان', 'Maysan'),
  Governorate('واسط', 'Wasit'),
  Governorate('صلاح الدين', 'Saladin'),
  Governorate('ديالى', 'Diyala'),
];
