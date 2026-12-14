import 'package:drHeals/core/helper/cacheNetworkImage.helper.dart';
import 'package:drHeals/core/helper/date.helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:insta_image_viewer/insta_image_viewer.dart';

class ReviewComponent extends StatelessWidget {
  final String userName;
  final int rating;
  final String reviewText;
  final String? imageUrl;
  final String date;

  const ReviewComponent({
    super.key,
    required this.userName,
    required this.rating,
    required this.reviewText,
    required this.imageUrl,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ---------- USER NAME + DATE ----------
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: colors.onSurface),
              ),
            ),

            Text(
              DateHelper.getDateInWords(date),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: colors.onSurfaceVariant),
            ),
          ],
        ),

        // ---------- STAR RATING ----------
        const SizedBox(height: 5),
        Row(
          children: List.generate(5, (index) {
            return Icon(index < rating ? Icons.star : Icons.star_border, size: 18, color: colors.secondary);
          }),
        ),

        // ---------- REVIEW TEXT ----------
        if (reviewText.isNotEmpty) const SizedBox(height: 5),
        if (reviewText.isNotEmpty) Text(reviewText, style: context.textStyles.titleMedium?.copyWith(fontSize: 14, height: 1.4)),

        // ---------- REVIEW IMAGE (OPTIONAL) ----------
        if (imageUrl?.isNotEmpty ?? false) const SizedBox(height: 12),
        if (imageUrl?.isNotEmpty ?? false) InstaImageViewer(child: CacheNetworkImageHelper.getImage(imageUrl ?? "", 100, 100, borderRadius: 10)),
        const SizedBox(height: 5),
      ],
    );
  }
}
