class RegexHelper {
  static RegExp nameRegex = RegExp(r'^[A-Za-z.]+(?: [A-Za-z.]+){0,2}$');
  static RegExp emailRegex = RegExp(r"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$");
  static RegExp mobileRegex = RegExp(r"^[6-9][0-9]{9}$");
  static RegExp cityRegex = RegExp(r"^[A-Za-z]{4,28}$");
  static RegExp ageRegex = RegExp(r"^(?:[2-7][0-9]|80)$");
  static RegExp pinCodeRegex = RegExp(r"^\d{6}$");
  static RegExp bankAccountNumberRegex = RegExp(r"^[a-zA-Z0-9]{9,18}$");
  static RegExp ifscCodeRegex = RegExp(r"^[A-Za-z]{4}0[A-Za-z0-9]{6}$");
  static RegExp panCardRegex = RegExp(r"^[A-Za-z]{5}[0-9]{4}[A-Za-z]{1}$");
}
