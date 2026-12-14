import 'package:drHeals/core/const/enum.const.dart';

class AppConst {
  static String authToken = "";
  static String appVersionForApi = "1.0.0";
  static String appVersion = "1.0.0";
  static String buildNumber = "1";
  static String platform = "android";
  static Env env = Env.development;

  static String appName = "Clarivance One";
  static String legalName = "Clarivance One";
  static String address = 'Ground Floor, Dag No. 2032, Kh. No. 899,\nJ.L. No. 312, Mouza - Deuli, Belda,\n West Midnapur, West Bengal - 721424';
  static String invoiceLogo = "assets/images/logo.png";

  static String appId = env == Env.development ? appIdDev : appIdProd;
  static String baseUrl = env == Env.development ? baseUrlDev : baseUrlProd;
  static String encryptionKey = env == Env.development ? encryptionKeyDev : encryptionKeyProd;
  static String socketUrl = env == Env.development ? socketUrlDev : socketUrlProd;

  // Development
  static const String appIdDev = "abcd1234";
  // static const String baseUrlDev = "https://devsaquib.edwidtech.com:8015/api/v1";
  static const String baseUrlDev = "https://devsaquib.edwidtech.com:7775/api/v1";
  // static const String baseUrlDev = "http://192.168.10.133:8015/api/v1";
  static const String encryptionKeyDev = "pharmarideEncryptionKey";
  static const String socketUrlDev = "http://devsaquib.edwidtech.com:8802";

  // Production
  static const String appIdProd = "abcd14353gd4536464sadasdasdHJGHJ234";
  static const String baseUrlProd = "https://api.clarivanceone.com/api/v1";
  static const String encryptionKeyProd = "gdfgdfgASDAS@FGHFGTY6756756";
  static const String socketUrlProd = "https://api.healtheasy.in/";

  static const String googleMapsApiKey = "AIzaSyAASED5ovoys0e4Xm3tGolXqO1SfqjCZ8M";

  //Payment Gateway
  static const String phonpeMerchantId = "AIzaSyArEK7xBqOADXzuIIb5H7iJWt2blGEYBso";
}
