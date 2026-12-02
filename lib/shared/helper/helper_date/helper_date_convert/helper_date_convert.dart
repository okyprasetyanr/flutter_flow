import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:intl/intl.dart';

class HelperDateConvert {
  static const String _uiPatternWithMinute = 'dd MMM yyyy HH:mm:ss';
  static const String _uiPatternDateOnly = 'dd MMM yyyy';
  static const String _uiPatternMonthOnly = 'MMM yyyy';

  static DateTime toDateTime(dynamic dateRaw) {
    if (dateRaw is DateTime) return dateRaw;
    if (dateRaw == null || dateRaw.toString().isEmpty) return DateTime.now();

    final parsedIso = DateTime.tryParse(dateRaw.toString());
    if (parsedIso != null) return parsedIso;

    try {
      return DateFormat(_uiPatternWithMinute).parse(dateRaw.toString());
    } catch (_) {
      try {
        return DateFormat(_uiPatternDateOnly).parse(dateRaw.toString());
      } catch (_) {
        try {
          return DateFormat(_uiPatternMonthOnly).parse(dateRaw.toString());
        } catch (_) {
          return DateTime.now();
        }
      }
    }
  }

  static String toDisplayUI({
    DateTime? date,
    bool withMinute = false,
    bool monthOnly = false,
  }) {
    final safeDate = date ?? DateTime.now();
    String pattern = _uiPatternDateOnly;
    if (withMinute) {
      pattern = _uiPatternWithMinute;
    } else if (monthOnly) {
      pattern = _uiPatternMonthOnly;
    }

    return DateFormat(pattern).format(safeDate);
  }

  static String toJsonISO(DateTime? date) {
    final safeDate = date ?? DateTime.now();
    return safeDate.toIso8601String();
  }

  static String getDate(DateTime? date) {
    final safeDate = date ?? DateTime.now();
    return "${safeDate.day}-${safeDate.month}-${safeDate.year}";
  }

  static String getHour(DateTime? date) {
    final safeDate = date ?? DateTime.now();

    devLog(
      "HelperDateConvert: getHour: ${safeDate.hour} - ${safeDate.minute}: $safeDate",
    );
    return "${safeDate.hour}:${safeDate.minute}";
  }

  static bool getToday(DateTime date) {
    devLog("HelperDateConvert: getToday: ${date.day} - ${DateTime.now().day}");
    return date.day == DateTime.now().day;
  }
}
