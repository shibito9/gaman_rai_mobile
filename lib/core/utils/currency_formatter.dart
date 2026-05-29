/// Utilidades para formateo de moneda
class CurrencyFormatter {
  CurrencyFormatter._();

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

  /// Formatea un valor a formato colombiano: $ 13.000.000
  static String formatCurrency(dynamic value) {
    final numValue = parseMoney(value);
    
    // Formateo manual para asegurar formato colombiano correcto
    final intValue = numValue.toInt();
    
    // Convertir a string y agregar separadores de miles
    final stringValue = intValue.toString();
    final buffer = StringBuffer();
    
    int count = 0;
    for (int i = stringValue.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(stringValue[i]);
      count++;
    }
    
    final formattedNumber = buffer.toString().split('').reversed.join('');
    
    return '\$ $formattedNumber';
  }
}
