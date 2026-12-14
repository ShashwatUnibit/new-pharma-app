import 'dart:math';

import 'package:intl/intl.dart';

class DateHelper {
  String dateFormat({required String date, required String format}) {
    try {
      DateTime dateTime = DateTime.parse(date);
      final DateFormat formatter = DateFormat(format);
      final String formatted = formatter.format(dateTime);
      return formatted;
    } catch (e) {
      return date;
    }
  }

  String dateFormatNull({required String? date, required String format}) {
    try {
      if (date == null) return "----";
      DateTime dateTime = DateTime.parse(date);
      final DateFormat formatter = DateFormat(format);
      final String formatted = formatter.format(dateTime);
      return formatted;
    } on Exception {
      return "";
    }
  }

  static String dateTimeConverter(DateTime dateTime) {
    List<String> dateSplitList = dateTime.toString().substring(0, 10).split("-");
    return "${dateSplitList[2]}-${dateSplitList[1]}-${dateSplitList[0]}";
  }

  static String dateTimeToTimeConverter(String dateTime) {
    if (dateTime.isEmpty) return "";
    try {
      DateTime? time = DateTime.tryParse(dateTime);
      if (time == null) return dateTime;
      return DateFormat("hh:mm a").format(time);
    } catch (e) {
      return dateTime;
    }
  }

  static String getDateInWords(String dateTimeString) {
    if (dateTimeString.length < 2) {
      return "--";
    }
    DateTime? parsedDate = DateTime.tryParse(dateTimeString)?.toLocal();
    if (parsedDate == null) return dateTimeString;
    DateTime currentTime = DateTime.now().toLocal();
    Duration difference = currentTime.difference(parsedDate);

    if (difference.inSeconds < 60) {
      return "just now";
    } else if (difference.inMinutes < 60) {
      return "few minutes ago";
    } else if (difference.inHours < 24) {
      return "few hours ago";
    } else if (difference.inDays == 1) {
      return "1 day ago";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} days ago";
    } else if (difference.inDays < 30) {
      int weeks = (difference.inDays / 7).floor();
      return "$weeks week${weeks > 1 ? 's' : ''} ago";
    } else if (difference.inDays < 365) {
      int months = (difference.inDays / 30).floor();
      return "$months month${months > 1 ? 's' : ''} ago";
    } else {
      int years = (difference.inDays / 365).floor();
      return "$years year${years > 1 ? 's' : ''} ago";
    }
  }

  static String getTimeWithPeriod(String timeString) {
    if (timeString.isEmpty) return "";
    DateTime parsedTime = DateFormat("HH:mm").parse(timeString);
    String formattedTime = DateFormat("hh:mm a").format(parsedTime);
    return formattedTime;
  }

  static String getTime24HourFormat(String timeString) {
    if (timeString.isEmpty) return "";
    DateTime parsedTime = DateFormat("hh:mm a").parse(timeString);
    String formattedTime = DateFormat("HH:mm").format(parsedTime);
    return formattedTime;
  }
}
