import 'package:intl/intl.dart';

/// Utilidades para formateo de moneda
class CurrencyFormatter {
  CurrencyFormatter._();

  static final NumberFormat _currencyFormat = NumberFormat.currency(
    locale: 'es_CO',
    symbol: '\$',
    decimalDigits: 0,
  );

  /// Parsea un valor a double desde números o strings con $, puntos o comas
  static double parseMoney(dynamic value) {
    if (value == null) return 0.0;
    
    // Si ya es numérico, retornarlo
    if (value is num) {
      return value.toDouble();
    }
    
    String text = value.toString().trim();
    
    // Eliminar símbolo de dólar y espacios
    text = text.replaceAll('\$', '').replaceAll(' ', '');
    
    // Reemplazar puntos por nada (separador de miles en Colombia)
    text = text.replaceAll('.', '');
    
    // Reemplazar comas por punto (separador decimal)
    text = text.replaceAll(',', '.');
    
    // Intentar convertir a double
    final parsed = double.tryParse(text);
    return parsed ?? 0.0;
  }

  /// Formatea un valor a formato colombiano: $ 7.000.000
  static String formatCurrency(dynamic value) {
    final numValue = parseMoney(value);
    return _currencyFormat.format(numValue);
  }
}
