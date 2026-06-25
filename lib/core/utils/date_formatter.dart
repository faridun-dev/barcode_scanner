import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static final _display = DateFormat('dd.MM.yyyy HH:mm');
  static final _date = DateFormat('dd.MM.yyyy');
  static final _time = DateFormat('HH:mm');

  static String format(DateTime dt) => _display.format(dt);
  static String date(DateTime dt) => _date.format(dt);
  static String time(DateTime dt) => _time.format(dt);

  static bool isToday(DateTime dt) {
    final now = DateTime.now();
    return dt.year == now.year && dt.month == now.month && dt.day == now.day;
  }
}
