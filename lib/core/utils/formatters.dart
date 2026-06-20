import 'package:intl/intl.dart';

final NumberFormat _moneyFormat = NumberFormat.currency(
  locale: 'es_NI',
  symbol: 'C\$',
  decimalDigits: 2,
);

String formatMoney(num value) {
  return _moneyFormat.format(value);
}
