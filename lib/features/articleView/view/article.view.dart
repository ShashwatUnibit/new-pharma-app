import 'package:drHeals/core/helper/date.helper.dart';
import 'package:drHeals/data/models/singleArticle.model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/features/articleView/controller/article.controller.dart';

class ArticleView extends StatelessWidget {
  const ArticleView({super.key, this.articleId});
  final String? articleId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ArticleController());
    if (articleId != null) {
      controller.fetchArticleDetails(articleId!);
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        controller.isLoading.value = false;
        controller.article.value = SingleArticleData();
        appRouter.pop();
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: context.colors.surface,
          body: Obx(
            () => controller.isLoading.value && controller.article.value.sId == null
                ? const Center(child: CircularProgressIndicator())
                : !controller.isLoading.value && controller.article.value.sId == null
                ? const Center(child: Text("No article item present."))
                : ListView(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                    children: [
                      Stack(
                        children: [
                          CacheNetworkImageHelper.getImage(controller.article.value.images?[0] ?? "", 250, double.infinity, borderRadius: 16),
                          Positioned(
                            top: 50,
                            left: 15,
                            child: GestureDetector(
                              onTap: () {
                                controller.isLoading.value = false;
                                controller.article.value = SingleArticleData();
                                appRouter.pop();
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
                                ),
                                child: Icon(Icons.arrow_back, color: const Color(0xFF000080), size: 20),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 15,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00BFA5), // Teal/Cyan color from design
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                controller.article.value.category ?? "General",
                                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controller.article.value.title ?? "",
                              style: context.textStyles.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF000080), // Deep blue from design
                                height: 1.25,
                                fontSize: 24,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Icon(Icons.person_outline, size: 20, color: context.colors.onSurfaceVariant.withValues(alpha: 0.7)),
                                const SizedBox(width: 6),
                                Text(
                                  controller.article.value.writtenBy ?? "Author",
                                  style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.7), fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(width: 20),
                                Icon(Icons.calendar_month_outlined, size: 20, color: context.colors.onSurfaceVariant.withValues(alpha: 0.7)),
                                const SizedBox(width: 6),
                                Text(
                                  DateHelper().dateFormat(date: controller.article.value.updatedAt ?? "", format: "dd MMM yyyy"),
                                  style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.7), fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                // GestureDetector(
                                //   onTap: () => controller.toggleLike(),
                                //   child: Row(
                                //     children: [
                                //       Icon(
                                //         controller.isLiked.value ? Icons.favorite : Icons.favorite_border,
                                //         size: 20,
                                //         color: controller.isLiked.value ? Colors.red : context.colors.onSurfaceVariant.withValues(alpha: 0.7),
                                //       ),
                                //       const SizedBox(width: 6),
                                //       Text(
                                //         "${controller.likes.value}",
                                //         style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                                // const SizedBox(width: 24),
                                Icon(Icons.trending_up, size: 20, color: context.colors.onSurfaceVariant.withValues(alpha: 0.7)),
                                const SizedBox(width: 6),
                                Text(
                                  "${controller.article.value.views ?? 1200} views", // Mocking 1.2k if empty for design fidelity
                                  style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(width: 24),
                                Icon(Icons.access_time, size: 20, color: context.colors.onSurfaceVariant.withValues(alpha: 0.7)),
                                const SizedBox(width: 6),
                                Text(
                                  controller.article.value.readingTime ?? "5 min read",
                                  style: context.textStyles.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const Divider(height: 32),
                            Html(
                              data: controller.article.value.description ?? "",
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
                            const SizedBox(height: 24),
                            if (controller.article.value.tags != null && controller.article.value.tags!.isNotEmpty)
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: controller.article.value.tags!.map<Widget>((tag) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(color: context.colors.shadow.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                                    child: Text(
                                      "#$tag",
                                      style: context.textStyles.bodySmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w700),
                                    ),
                                  );
                                }).toList(),
                              ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
