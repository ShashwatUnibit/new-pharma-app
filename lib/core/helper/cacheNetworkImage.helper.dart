import 'package:drHeals/core/utils/theme.util.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CacheNetworkImageHelper {
  /// Resolves the given [rawUrl] into a safe and format-compatible image URL.
  /// Server images on edepto.downlink.in are AVIF files with .jpg extensions,
  /// which fail Android's native image decoder on older OS versions or devices
  /// without AV1 support. This safely transforms them into universal WebP.
  static String resolveImageUrl(String? rawUrl) {
    if (rawUrl == null) return '';
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty ||
        trimmed == 'null' ||
        trimmed == 'undefined' ||
        (!trimmed.startsWith('http://') && !trimmed.startsWith('https://'))) {
      return '';
    }

    if (trimmed.contains('wsrv.nl')) {
      return trimmed;
    }

    final isAvifOrEdepto = trimmed.contains('edepto.downlink.in') ||
        trimmed.toLowerCase().endsWith('.avif') ||
        trimmed.toLowerCase().contains('.avif?');

    if (isAvifOrEdepto) {
      return 'https://wsrv.nl/?url=${Uri.encodeComponent(trimmed)}&output=webp';
    }

    return trimmed;
  }

  static Container getImage(
    String url,
    double? height,
    double? width, {
    double borderRadius = 0,
    double padding = 0,
    BoxFit boxFit = BoxFit.cover,
    Color color = Colors.transparent,
    Color borderColor = Colors.transparent,
    double borderWidth = 0,
  }) {
    final resolvedUrl = resolveImageUrl(url);

    if (resolvedUrl.isEmpty) {
      return Container(
        height: height,
        width: width,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          color: color,
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Center(
          child: Icon(
            Icons.image_outlined,
            color: Colors.grey.shade400,
            size: (width != null && height != null)
                ? (width < height ? width * 0.35 : height * 0.35)
                : 24,
          ),
        ),
      );
    }

    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        color: color,
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: CachedNetworkImage(
        imageUrl: resolvedUrl,
        height: height,
        width: width,
        placeholder: (context, url) => DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
            border: Border.all(color: borderColor),
          ),
          child: const CupertinoActivityIndicator(color: Colors.grey),
        ),
        errorWidget: (context, errorUrl, error) {
          if (!errorUrl.contains('wsrv.nl') &&
              (errorUrl.startsWith('http://') || errorUrl.startsWith('https://'))) {
            final fallbackUrl =
                'https://wsrv.nl/?url=${Uri.encodeComponent(errorUrl)}&output=webp';
            return CachedNetworkImage(
              imageUrl: fallbackUrl,
              height: height,
              width: width,
              placeholder: (context, url) =>
                  const CupertinoActivityIndicator(color: Colors.grey),
              errorWidget: (context, url, err) =>
                  Icon(Icons.image_outlined, color: context.colors.outline),
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  image: DecorationImage(image: imageProvider, fit: boxFit),
                ),
              ),
            );
          }
          return Icon(Icons.image_outlined, color: context.colors.outline);
        },
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            image: DecorationImage(image: imageProvider, fit: boxFit),
          ),
        ),
      ),
    );
  }
}
