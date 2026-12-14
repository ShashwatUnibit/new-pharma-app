import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import '../../data/models/orderDetails.model.dart';
import '../const/app.const.dart';
import 'date.helper.dart';

class PDFHelper {
  static Future<void> generateInvoicePDF(OrderDetailsData orderDetailsData) async {
    try {
      AppController appController = Get.find<AppController>();
      final pdf = pw.Document();

      // Use built-in Helvetica fonts because Roboto assets are missing
      final roboto = pw.Font.helvetica();
      final robotoBold = pw.Font.helveticaBold();

      final logoBytes = await rootBundle.load(AssetUtil.logo());
      final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());
      List<Products> productsList = orderDetailsData.products ?? [];

      final now = DateTime.now();
      final invoiceDate = DateHelper().dateFormat(date: now.toString(), format: "MMM d, yyyy");

      final displayOrderId =
          orderDetailsData.OID ?? ((orderDetailsData.id != null && orderDetailsData.id!.length >= 6) ? orderDetailsData.id!.substring(0, 6).toUpperCase() : (orderDetailsData.id?.toUpperCase() ?? ''));

      // Branding Colors
      const primaryBlue = PdfColor.fromInt(0xFF0010A4);
      const lightGrey = PdfColor.fromInt(0xFFF1F5F9);
      // const borderGrey = PdfColor.fromInt(0xFFE2E8F0);
      // const textGrey = PdfColor.fromInt(0xFF64748B);
      // final orange = PdfColor.fromHex("#CC5500");

      String formatPrice(num? value) {
        if (value == null) return "Rs 0";
        return "Rs ${value.toStringAsFixed(2).replaceAll(RegExp(r'\.00$'), '')}";
      }

      num currentItemTotalInclTax = 0;
      num currentTotalGST = 0;

      for (final item in productsList) {
        final sellingPrice = item.priceAtPurchase ?? 0;
        final taxablePrice = item.productId?.pricingAndOffers?.taxablePrice ?? 0;
        final qty = item.quantity ?? 0;

        currentItemTotalInclTax += sellingPrice * qty;
        currentTotalGST += (sellingPrice - taxablePrice) * qty;
      }

      pw.Widget addressBlock(String title, String name, String address, String pin, String state, String country) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              title,
              style: pw.TextStyle(font: roboto, fontSize: 10, color: PdfColors.black),
            ),
            pw.SizedBox(height: 8),
            pw.Text(name, style: pw.TextStyle(font: robotoBold, fontSize: 11)),
            pw.SizedBox(height: 4),
            pw.SizedBox(
              width: 180,
              child: pw.Text(address, style: pw.TextStyle(font: roboto, fontSize: 10, height: 1.4)),
            ),
            pw.Text("$state - $pin", style: pw.TextStyle(font: roboto, fontSize: 10)),
            pw.Text(country, style: pw.TextStyle(font: roboto, fontSize: 10)),
          ],
        );
      }

      pw.Widget metaRow(String label, String value) {
        return pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 4),
          child: pw.Row(
            mainAxisSize: pw.MainAxisSize.min,
            children: [
              pw.Text(
                "$label : ",
                style: pw.TextStyle(font: roboto, fontSize: 10, color: PdfColors.black),
              ),
              pw.Text(value, style: pw.TextStyle(font: roboto, fontSize: 10)),
            ],
          ),
        );
      }

      pw.Widget summaryItem(String label, String value, {bool isTotal = false, bool isNegative = false, bool isHighlight = false}) {
        return pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 12),
          decoration: isTotal ? pw.BoxDecoration(color: lightGrey, borderRadius: pw.BorderRadius.circular(4)) : null,
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                label,
                style: pw.TextStyle(font: isTotal ? robotoBold : roboto, fontSize: isTotal ? 12 : 10, color: isTotal ? PdfColors.black : PdfColors.black),
              ),
              pw.Text(
                isNegative ? value : value,
                style: pw.TextStyle(
                  font: isTotal ? robotoBold : roboto,
                  fontSize: isTotal ? 12 : 10,
                  color: isNegative && isHighlight
                      ? PdfColors.green
                      : isNegative
                      ? PdfColors.red
                      : isHighlight
                      ? primaryBlue
                      : PdfColors.black,
                ),
              ),
            ],
          ),
        );
      }

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          footer: (pw.Context context) {
            return pw.Column(
              children: [
                pw.Divider(color: PdfColors.black),
                pw.SizedBox(height: 10),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "This is not an invoice it is an automatically generated order confirmation receipt, Invoice would be sent soon.",
                      style: pw.TextStyle(font: roboto, fontSize: 10, color: PdfColors.black),
                    ),
                    pw.Text(
                      "Page ${context.pageNumber} of ${context.pagesCount}",
                      style: pw.TextStyle(font: roboto, fontSize: 8, color: PdfColors.black),
                    ),
                  ],
                ),
              ],
            );
          },
          build: (pw.Context context) => [
            // Header
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Image(logoImage, width: 60, height: 60),
                      pw.SizedBox(height: 8),
                      pw.Text(
                        "Clarivance Global",
                        style: pw.TextStyle(font: robotoBold, fontSize: 14, color: PdfColors.black),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "No. 4/11, NEAR RAM INDUSTRIES,\nBOMMASANDRA INDUSTRIAL AREA,\nANEKAL TALUK, BANGALORE - 560099",
                        maxLines: 3,
                        style: pw.TextStyle(font: roboto, fontSize: 10, color: PdfColors.black),
                      ),
                      pw.SizedBox(height: 8),
                      pw.Text(
                        "DL20 : KA-B62-285102, DL21 : KA-B62-285103",
                        maxLines: 1,
                        style: pw.TextStyle(font: roboto, fontSize: 9, color: PdfColors.black),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "GSTIN : 29BCIPJ8337C1ZH",
                        maxLines: 1,
                        style: pw.TextStyle(font: roboto, fontSize: 9, color: PdfColors.black),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "PAN : BCIPJ8337C",
                        maxLines: 1,
                        style: pw.TextStyle(font: roboto, fontSize: 9, color: PdfColors.black),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "FSSAI : 21226007001997",
                        maxLines: 1,
                        style: pw.TextStyle(font: roboto, fontSize: 9, color: PdfColors.black),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(width: 20),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(
                      "Order Confirmation Receipt",
                      style: pw.TextStyle(font: roboto, fontSize: 22, color: primaryBlue),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text("Order: #$displayOrderId", style: pw.TextStyle(font: roboto, fontSize: 10, fontWeight: pw.FontWeight.bold)),
                  ],
                ),
              ],
            ),

            pw.SizedBox(height: 40),

            // Addresses
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      addressBlock(
                        "Bill To",
                        appController.state.userData.username ?? 'User Name',
                        orderDetailsData.address?.completeAddress ?? 'Address',
                        orderDetailsData.address?.pinCode ?? 'Pincode',
                        "${orderDetailsData.address?.city ?? 'City'}, ${orderDetailsData.address?.state ?? 'State'}",
                        "India",
                      ),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Patient Name: ",
                              style: pw.TextStyle(font: roboto, fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.black),
                            ),
                            pw.TextSpan(
                              text: orderDetailsData.orderFor == "myself" ? (appController.state.userData.username ?? "Patient Name") : (orderDetailsData.patientName ?? 'Patient Name'),
                              style: pw.TextStyle(font: roboto, fontSize: 9, color: PdfColors.black),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(width: 40),
                pw.Expanded(
                  child: addressBlock(
                    "Ship To",
                    orderDetailsData.address?.fullName ?? "User Name",
                    orderDetailsData.address?.completeAddress ?? 'Address',
                    orderDetailsData.address?.pinCode ?? 'Pincode',
                    "${orderDetailsData.address?.city ?? 'City'}, ${orderDetailsData.address?.state ?? 'State'}",
                    "India",
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 30),

            // Meta Details
            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [metaRow("Invoice Date", invoiceDate), metaRow("Sales Order", displayOrderId), metaRow("Payment Mode", orderDetailsData.paymentMethod?.capitalizeFirst ?? 'Online')],
              ),
            ),

            pw.SizedBox(height: 20),

            // Table
            pw.Table(
              columnWidths: {
                0: const pw.FixedColumnWidth(35), // #
                1: const pw.FlexColumnWidth(3), // Item & Description
                2: const pw.FixedColumnWidth(50), // HSN
                3: const pw.FixedColumnWidth(60), // MRP
                4: const pw.FixedColumnWidth(60), // Discount
                5: const pw.FixedColumnWidth(60), // Qty
                // 6: const pw.FixedColumnWidth(80), // Taxable Value
                // 7: const pw.FixedColumnWidth(35), // GST %
                // 8: const pw.FixedColumnWidth(50), // GST Amount
                9: const pw.FixedColumnWidth(110), // Total
              },
              children: [
                // Table Header
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: lightGrey),
                  children: [
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "S.No.",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "Item",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "Dosage",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    // pw.Padding(
                    //   padding: const pw.EdgeInsets.all(5),
                    //   child: pw.Text(
                    //     "Batch",
                    //     style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                    //     textAlign: pw.TextAlign.center,
                    //   ),
                    // ),
                    // pw.Padding(
                    //   padding: const pw.EdgeInsets.all(5),
                    //   child: pw.Text(
                    //     "Expiry",
                    //     style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                    //     textAlign: pw.TextAlign.center,
                    //   ),
                    // ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "MRP",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "Discount",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "Qty",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    // pw.Padding(
                    //   padding: const pw.EdgeInsets.all(5),
                    //   child: pw.Text(
                    //     "Taxable Value",
                    //     style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                    //     textAlign: pw.TextAlign.right,
                    //   ),
                    // ),
                    // pw.Padding(
                    //   padding: const pw.EdgeInsets.all(5),
                    //   child: pw.Text(
                    //     "GST %",
                    //     style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                    //     textAlign: pw.TextAlign.right,
                    //   ),
                    // ),
                    // pw.Padding(
                    //   padding: const pw.EdgeInsets.all(5),
                    //   child: pw.Text(
                    //     "GST",
                    //     style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                    //     textAlign: pw.TextAlign.right,
                    //   ),
                    // ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        "Amount",
                        style: pw.TextStyle(font: robotoBold, fontSize: 8, color: PdfColors.black),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Table Body
                ...List.generate(productsList.length, (index) {
                  final item = productsList[index];
                  final product = item.productId;
                  final title = product?.descriptions?.title ?? "Product";
                  final manufacturer = product?.brandName ?? "";
                  final dosage = item.dosage != null ? "${item.dosage?.morning} - ${item.dosage?.afternoon} - ${item.dosage?.night}" : "--";
                  // final hsn = product?.descriptions?.hsn ?? "-";
                  // final batch = product?.descriptions?.batch ?? "-";
                  // final expiry = product?.descriptions?.expiryDate ?? "-";
                  final mrp = product?.pricingAndOffers?.price ?? 0;
                  final discount = product?.pricingAndOffers?.discountPercentage ?? 0;
                  final qty = item.quantity?.toInt() ?? 0;
                  final sellingPrice = item.priceAtPurchase ?? 0;
                  final taxablePrice = product?.pricingAndOffers?.taxablePrice ?? 0;
                  final gstPercentage = product?.pricingAndOffers?.gstPercentage ?? 0;

                  return pw.TableRow(
                    decoration: const pw.BoxDecoration(
                      border: pw.Border(bottom: pw.BorderSide(color: PdfColors.black)),
                    ),
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Text("${index + 1}", style: pw.TextStyle(font: roboto, fontSize: 8)),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(title, style: pw.TextStyle(font: robotoBold, fontSize: 9)),
                            if (manufacturer.isNotEmpty)
                              pw.Text(
                                manufacturer,
                                style: pw.TextStyle(font: roboto, fontSize: 7, color: PdfColors.black),
                              ),
                          ],
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Text(
                          dosage,
                          style: pw.TextStyle(font: roboto, fontSize: 8),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      // pw.Padding(
                      //   padding: const pw.EdgeInsets.all(5),
                      //   child: pw.Text(
                      //     batch,
                      //     style: pw.TextStyle(font: roboto, fontSize: 8),
                      //     textAlign: pw.TextAlign.center,
                      //   ),
                      // ),
                      // pw.Padding(
                      //   padding: const pw.EdgeInsets.all(5),
                      //   child: pw.Text(
                      //     DateHelper().dateFormat(date: expiry, format: "dd/MM/yyyy"),
                      //     style: pw.TextStyle(font: roboto, fontSize: 8),
                      //     textAlign: pw.TextAlign.center,
                      //   ),
                      // ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Text(
                          formatPrice(mrp),
                          style: pw.TextStyle(font: roboto, fontSize: 8),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Text(
                          "${discount.toStringAsFixed(2)}%",
                          style: pw.TextStyle(font: roboto, fontSize: 8),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Text(
                          "$qty",
                          style: pw.TextStyle(font: robotoBold, fontSize: 8),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      // pw.Padding(
                      //   padding: const pw.EdgeInsets.all(5),
                      //   child: pw.Text(
                      //     formatPrice(taxablePrice * qty),
                      //     style: pw.TextStyle(font: roboto, fontSize: 8),
                      //     textAlign: pw.TextAlign.right,
                      //   ),
                      // ),
                      // pw.Padding(
                      //   padding: const pw.EdgeInsets.all(5),
                      //   child: pw.Text(
                      //     "${gstPercentage.toStringAsFixed(0)}%",
                      //     style: pw.TextStyle(font: roboto, fontSize: 8),
                      //     textAlign: pw.TextAlign.right,
                      //   ),
                      // ),
                      // pw.Padding(
                      //   padding: const pw.EdgeInsets.all(5),
                      //   child: pw.Text(
                      //     formatPrice((sellingPrice - taxablePrice) * qty),
                      //     style: pw.TextStyle(font: roboto, fontSize: 8),
                      //     textAlign: pw.TextAlign.right,
                      //   ),
                      // ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(5),
                        child: pw.Text(
                          formatPrice(sellingPrice * qty),
                          style: pw.TextStyle(font: robotoBold, fontSize: 8),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),

            pw.SizedBox(height: 30),

            // Summary
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Spacer(flex: 2),
                pw.Expanded(
                  flex: 2,
                  child: pw.Column(
                    children: [
                      summaryItem("Item Total", "Rs ${currentItemTotalInclTax.toStringAsFixed(2)}"),
                      // summaryItem(
                      //   "Taxable Value",
                      //   "Rs ${((orderDetailsData.paymentSummary?.itemTotal ?? 0) - ((orderDetailsData.paymentSummary?.discountTotal ?? 0) + (orderDetailsData.paymentSummary?.totalGst ?? 0))).toStringAsFixed(2)}",
                      // ),
                      // summaryItem("Total GST", "Rs ${currentTotalGST.toStringAsFixed(2)}"),
                      if ((orderDetailsData.paymentSummary?.taxAndServiceCharge ?? 0) > 0)
                        summaryItem("Platform Fee", "Rs ${orderDetailsData.paymentSummary?.taxAndServiceCharge?.toStringAsFixed(2)}"),
                      if (orderDetailsData.paymentSummary?.codCharge != null && orderDetailsData.paymentSummary!.codCharge! > 0)
                        summaryItem("COD Charges", "Rs ${orderDetailsData.paymentSummary?.codCharge?.toStringAsFixed(2)}"),
                      if ((orderDetailsData.paymentSummary?.shippingFee ?? 0) > 0) summaryItem("Shipping Fee", "Rs ${orderDetailsData.paymentSummary?.shippingFee?.toStringAsFixed(2)}"),
                      if ((orderDetailsData.paymentSummary?.couponDiscount ?? 0) > 0)
                        summaryItem("Coupon Discount", "-Rs ${orderDetailsData.paymentSummary?.couponDiscount?.toStringAsFixed(2)}", isNegative: true, isHighlight: true),
                      // if (currentSavings > 0) summaryItem("Total Savings", "-Rs ${currentSavings.toStringAsFixed(2)}", isNegative: true, isHighlight: true),
                      if ((orderDetailsData.paymentSummary?.walletPayment ?? 0) > 0)
                        summaryItem("Wallet Deduction", "-Rs ${orderDetailsData.paymentSummary?.walletPayment?.toStringAsFixed(2)}", isNegative: true, isHighlight: true),

                      pw.SizedBox(height: 8),
                      summaryItem("Total", "Rs ${orderDetailsData.paymentSummary?.finalTotal?.toStringAsFixed(2) ?? '0.00'}", isTotal: true),
                      // pw.Padding(
                      //   padding: const pw.EdgeInsets.only(top: 4, right: 12),
                      //   child: pw.Align(
                      //     alignment: pw.Alignment.centerRight,
                      //     child: pw.Text(
                      //       "(Tax Inclusive)",
                      //       style: pw.TextStyle(font: roboto, fontSize: 8, color: PdfColors.black),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );

      String? filePath;
      final safeId = (orderDetailsData.OID ?? orderDetailsData.id ?? DateTime.now().millisecondsSinceEpoch.toString()).replaceAll(RegExp(r'[^\w\-]'), '_');
      final fileName = '${AppConst.appName}_invoice_$safeId.pdf';

      if (Platform.isAndroid) {
        // Standard public Download folder
        filePath = '/storage/emulated/0/Download/$fileName';
      } else {
        // Fallback for other platforms
        var dir = await getApplicationDocumentsDirectory();
        filePath = '${dir.path}/$fileName';
      }

      final file = File(filePath);

      // Backup check if public storage fails on Android 11+ without MANAGE_EXTERNAL_STORAGE
      try {
        await file.writeAsBytes(await pdf.save());
      } catch (e) {
        // Fallback to app-specific directory if public storage is restricted
        var dir = await getApplicationDocumentsDirectory();
        filePath = '${dir.path}/$fileName';
        final fallbackFile = File(filePath);
        await fallbackFile.writeAsBytes(await pdf.save());
      }

      final openResult = await OpenFile.open(filePath);
      if (openResult.type != ResultType.done) {
        debugPrint('OpenFile notice: ${openResult.message}');
      }
    } catch (e, stackTrace) {
      debugPrint('Failed to generate or open invoice PDF: $e\n$stackTrace');
      SnackBarHelper.error('Failed to generate or open invoice PDF');
    }
  }
}
