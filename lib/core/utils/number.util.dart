class NumberUtil {
  static String formatNumber(num? number) {
    if (number == null) return "--";

    final value = number.toDouble().abs();
    final sign = number < 0 ? "-" : "";
    if (value >= 1e9) {
      return "$sign${truncateToDecimal(value / 1e9, decimalPlaces: 1)}B";
    } else if (value >= 1e6) {
      return "$sign${truncateToDecimal(value / 1e6, decimalPlaces: 1)}M";
    } else if (value >= 1e3) {
      return "$sign${truncateToDecimal(value / 1e3, decimalPlaces: 1)}K";
    } else {
      return number.toString();
    }
  }

  static String truncateToDecimal(num value, {int decimalPlaces = 2}) {
    final rounded = double.parse(value.toDouble().toStringAsFixed(decimalPlaces + 4));
    final parts = rounded.toString().split('.');
    if (parts.length == 1) return rounded.toString();
    final decimal = parts[1];
    final truncatedDecimal = decimal.length > decimalPlaces ? decimal.substring(0, decimalPlaces) : decimal;
    return "${parts[0]}.$truncatedDecimal".replaceAll(RegExp(r'\.0$'), '');
  }

  static String getSellingPrice(num? price, num? discount) {
    if (price == null) return "--";
    final selling = (price - (discount ?? 0)).clamp(0, double.infinity);
    return truncateToDecimal(selling);
  }

  static bool isDiscounted(num? discount) {
    if (discount == null || discount <= 0) return false;
    return true;
  }

  static String getCommaFormattedNumber(num? number) {
    if (number == null) return "--";

    String numStr = truncateToDecimal(number.toDouble());
    List<String> parts = numStr.split('.');

    String integerPart = parts[0];
    if (integerPart.length <= 3) {
      return numStr;
    }

    String lastThree = integerPart.substring(integerPart.length - 3);
    String remaining = integerPart.substring(0, integerPart.length - 3);

    remaining = remaining.replaceAllMapped(RegExp(r'(\d{1,2})(?=(\d{2})+(?!\d))'), (Match m) => '${m[1]},');

    String result = '$remaining,$lastThree';
    if (parts.length > 1) {
      result += '.${parts[1]}';
    }

    return result;
  }
}
