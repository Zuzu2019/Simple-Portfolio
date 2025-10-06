 import 'package:intl/intl.dart';

final formatCurrency = NumberFormat.currency(
    locale: 'en_US', // Puedes cambiarlo a 'es_MX' si quieres formato mexicano
    symbol: '\$',    // Símbolo de la moneda
    decimalDigits: 2,
  );