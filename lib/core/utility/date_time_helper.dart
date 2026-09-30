import 'package:intl/intl.dart';

class DateTimeHelper {
  static String getHour(int? timestamp) {
    if (timestamp == null) {
      return "";
    }

    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    //return DateFormat('hh:mm a').format(dateTime);
    return DateFormat('hh:mm a').format(dateTime);
  }

  static String getHourDate(int? timestamp) {
    if (timestamp == null) {
      return "";
    }

    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    //return DateFormat('hh:mm a').format(dateTime);
    return DateFormat('dd MMM, hh:mm a').format(dateTime);
  }

  static String formatDateInDay(int? timestamp) {
    if (timestamp != null) {
      final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

      return DateFormat('EEEE, d MMM yy').format(date);
    }
    return "";
  }

  static String formatChipDate(int? timestamp) {
    if (timestamp == null) return "";

    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    return DateFormat('dd MMM').format(date);
  }
}
