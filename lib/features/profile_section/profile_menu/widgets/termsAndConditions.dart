import 'package:flutter/material.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter_html/flutter_html.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({super.key, required this.termsAndConditions});

  final String termsAndConditions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Terms & Conditions",
          style: context.textStyles.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1E293B), fontSize: 18),
        ),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.of(context).pop()),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF1E293B),
      ),
      body: Html(
        data: termsAndConditions,
        style: {
          "table": Style(backgroundColor: const Color.fromARGB(0x50, 0xee, 0xee, 0xee)),
          "th": Style(padding: HtmlPaddings.all(6), backgroundColor: Colors.grey),
          "td": Style(
            padding: HtmlPaddings.all(6),
            border: const Border(bottom: BorderSide(color: Colors.grey)),
          ),
          'h5': Style(maxLines: 2, textOverflow: TextOverflow.ellipsis),
          'flutter': Style(display: Display.block, fontSize: FontSize(5, Unit.em)),
          ".second-table": Style(backgroundColor: Colors.transparent),
          ".second-table tr td:first-child": Style(fontWeight: FontWeight.bold, textAlign: TextAlign.end),
        },
        extensions: [
          TagWrapExtension(
            tagsToWrap: {"table"},
            builder: (child) {
              return SingleChildScrollView(scrollDirection: Axis.horizontal, child: child);
            },
          ),
          TagExtension(
            tagsToExtend: {"flutter"},
            builder: (context) => CssBoxWidget(
              style: context.styledElement!.style,
              child: FlutterLogo(
                style: context.attributes['horizontal'] != null ? FlutterLogoStyle.horizontal : FlutterLogoStyle.markOnly,
                textColor: context.styledElement!.style.color!,
                size: context.styledElement!.style.fontSize!.value,
              ),
            ),
          ),
        ],
        onLinkTap: (url, _, __) {
          debugPrint("Opening $url...");
        },
        onCssParseError: (css, messages) {
          debugPrint("css that errored: $css");
          debugPrint("error messages:");
          for (var element in messages) {
            debugPrint(element.toString());
          }
          return '';
        },
      ),
    );
  }
}
