/// Utilidades para normalización de texto
class TextNormalizer {
  TextNormalizer._();

  /// Normaliza texto: elimina espacios extras, convierte a String
  static String normalizeText(dynamic value) {
    if (value == null) return '';
    return value.toString().trim();
  }

  /// Normaliza clave: minúsculas, sin tildes, solo letras/números con guiones bajos
  static String normalizeKey(dynamic value) {
    String text = normalizeText(value).toLowerCase();
    
    // Eliminar tildes básicas
    const tildes = {
      'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u',
      'à': 'a', 'è': 'e', 'ì': 'i', 'ò': 'o', 'ù': 'u',
      'ä': 'a', 'ë': 'e', 'ï': 'i', 'ö': 'o', 'ü': 'u',
      'â': 'a', 'ê': 'e', 'î': 'i', 'ô': 'o', 'û': 'u',
      'ñ': 'n',
    };
    
    for (final entry in tildes.entries) {
      text = text.replaceAll(entry.key, entry.value);
    }
    
    // Reemplazar caracteres que no sean letras o números por guion bajo
    text = text.replaceAll(RegExp(r'[^a-z0-9]'), '_');
    
    // Eliminar guiones bajos al inicio/final y múltiples consecutivos
    text = text.replaceAll(RegExp(r'_+'), '_');
    text = text.replaceAll(RegExp(r'^_|_$'), '');
    
    return text;
  }

  /// Normaliza documento: deja solo números para comparación
  static String normalizeDocument(dynamic value) {
    String text = normalizeText(value);
    return text.replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Formatea documento con puntos de miles si es numérico
  static String formatDocument(dynamic value) {
    String numbers = normalizeDocument(value);
    if (numbers.isEmpty) return normalizeText(value);
    
    // Formatear con puntos de miles
    final buffer = StringBuffer();
    for (int i = 0; i < numbers.length; i++) {
      if (i > 0 && (numbers.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(numbers[i]);
    }
    
    return buffer.toString();
  }

  /// Sanitiza nombre de archivo: elimina caracteres inválidos, limita longitud
  static String safeFileName(String value) {
    // Eliminar caracteres inválidos para nombre de archivo
    String sanitized = value.replaceAll(RegExp(r'[<>:"/\\|?*]'), '');
    // Reemplazar espacios por guion bajo
    sanitized = sanitized.replaceAll(' ', '_');
    // Limitar a máximo 120 caracteres
    if (sanitized.length > 120) {
      sanitized = sanitized.substring(0, 120);
    }
    return sanitized;
  }

  /// Compacta contratos con mismo prefijo: 434-01-004424, 434-01-004425 -> 434-01: 004424, 004425
  static String compactContracts(List<String> contracts) {
    if (contracts.isEmpty) return '';
    
    // Agrupar contratos por prefijo (antes del último guion)
    final Map<String, List<String>> grouped = {};
    
    for (final contract in contracts) {
      final parts = contract.split('-');
      if (parts.length >= 3) {
        final prefix = '${parts[0]}-${parts[1]}';
        final suffix = parts.sublist(2).join('-');
        grouped.putIfAbsent(prefix, () => []).add(suffix);
      } else {
        // Contratos con formato diferente, conservarlos
        grouped.putIfAbsent('', () => []).add(contract);
      }
    }
    
    // Construir resultado
    final result = <String>[];
    for (final entry in grouped.entries) {
      if (entry.key.isEmpty) {
        result.addAll(entry.value);
      } else {
        result.add('${entry.key}: ${entry.value.join(', ')}');
      }
    }
    
    return result.join('; ');
  }
}
