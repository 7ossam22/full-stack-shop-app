import 'package:shop/config/env/env.dart';

class PriceFormatter {
  PriceFormatter._();

  /// 18900 → "EGP 18,900"; 12.5 → "EGP 12.50".
  static String format(double price) {
    final bool whole = price == price.roundToDouble();
    final String fixed = price.toStringAsFixed(whole ? 0 : 2);
    final List<String> parts = fixed.split('.');
    final String digits = parts.first;
    final StringBuffer grouped = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      final int fromEnd = digits.length - i;
      grouped.write(digits[i]);
      if (fromEnd > 1 && fromEnd % 3 == 1) grouped.write(',');
    }
    final String decimals = parts.length > 1 ? '.${parts[1]}' : '';
    return '${Env.kCurrency} $grouped$decimals';
  }
}
