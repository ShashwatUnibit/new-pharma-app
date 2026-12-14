import 'package:get/get.dart';
import '../../data/models/productDetails.model.dart';

class VariantNameHelper {
  static String getVariant(String? variantId, List<VariantOptions>? variantOptions) {
    if (variantId == null || variantId.isEmpty) return "";
    if (variantOptions == null || variantOptions.isEmpty) return "($variantId)";
    VariantOptions? variant = variantOptions.firstWhereOrNull((element) => element.variantId == variantId);
    if (variant == null) return "($variantId)";

    String vartiantText = variant.attributes?.values?.entries.map((e) => "${e.key.capitalizeFirst}: ${e.value}").join(", ") ?? "";

    return vartiantText;
  }
}
