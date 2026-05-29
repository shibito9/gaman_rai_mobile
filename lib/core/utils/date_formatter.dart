import 'package:intl/intl.dart';

/// Utilidades para formateo de fechas
class DateFormatter {
  DateFormatter._();

  static final DateFormat _displayFormat = DateFormat('dd/MM/yyyy');
  static final DateFormat _periodFormat = DateFormat('yyyy-MM');
  static final DateFormat _spanishFormat = DateFormat("dd 'de' MMMM 'de' yyyy", 'es_ES');

  /// Parsea fecha desde DateTime o string (yyyy-MM-dd, yyyy-MM-dd HH:mm:ss, dd/MM/yyyy, dd/MM/yyyy HH:mm:ss)
  static DateTime? parseOperationDate(dynamic value) {
    if (value == null) return null;
    
    // Si ya es DateTime, retornarlo
    if (value is DateTime) {
      return value;
    }
    
    String text = value.toString().trim();
    
    // Intentar formato yyyy-MM-dd HH:mm:ss (con hora)
    if (RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$').hasMatch(text)) {
      final parts = text.split(' ');
      try {
        final dateParts = parts[0].split('-');
        return DateTime(
          int.parse(dateParts[0]),
          int.parse(dateParts[1]),
          int.parse(dateParts[2]),
        );
      } catch (_) {
        return null;
      }
    }
    
    // Intentar formato yyyy-MM-dd (sin hora)
    if (RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(text)) {
      final parts = text.split('-');
      try {
        return DateTime(
          int.parse(parts[0]),
          int.parse(parts[1]),
          int.parse(parts[2]),
        );
      } catch (_) {
        return null;
      }
    }
    
    // Intentar formato dd/MM/yyyy HH:mm:ss (con hora)
    if (RegExp(r'^\d{2}/\d{2}/\d{4} \d{2}:\d{2}:\d{2}$').hasMatch(text)) {
      final parts = text.split(' ');
      try {
        final dateParts = parts[0].split('/');
        return DateTime(
          int.parse(dateParts[2]),
          int.parse(dateParts[1]),
          int.parse(dateParts[0]),
        );
      } catch (_) {
        return null;
      }
    }
    
    // Intentar formato dd/MM/yyyy (sin hora)
    if (RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(text)) {
      final parts = text.split('/');
      try {
        return DateTime(
          int.parse(parts[2]),
          int.parse(parts[1]),
          int.parse(parts[0]),
        );
      } catch (_) {
        return null;
      }
    }
    
    return null;
  }

  /// Formatea fecha a dd/MM/yyyy
  static String formatDate(DateTime? value) {
    if (value == null) return '';
    return _displayFormat.format(value);
  }

  /// Retorna periodo yyyy-MM
  static String getPeriod(DateTime? value) {
    if (value == null) return '';
    return _periodFormat.format(value);
  }

  /// Convierte fecha a texto en español: 04 de mayo de 2026
  static String dateToSpanishText(DateTime value) {
    return _spanishFormat.format(value);
  }
}
