# iraq_kit — أدوات عراقية للمطورين

```dart
IraqiPhone.tryParse('٠٧٧٠١٢٣٤٥٦٧')?.e164; // +9647701234567
formatIqd(1250000);                       // 1,250,000 د.ع
iraqiGovernorates.length;                 // 19
```

شركة الاتصالات تُستنتج من بداية الرقم، وقد تختلف إذا نُقل الرقم.

الاختبار: `dart test/iraq_kit_test.dart`
