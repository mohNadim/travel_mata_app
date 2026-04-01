import 'package:flutter/material.dart';

import 'image_fallback.dart';
import 'image_placeholder.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String imageUrl;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final Widget image = Image.network(
      imageUrl,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }

        final int? totalBytes = loadingProgress.expectedTotalBytes;
        final int loadedBytes = loadingProgress.cumulativeBytesLoaded;
        final double? progress =
            totalBytes == null ? null : loadedBytes / totalBytes;

        return ImagePlaceholder(progress: progress);
      },
      errorBuilder: (context, error, stackTrace) {
        return const ImageFallback();
      },
    );

    if (borderRadius == null) {
      return image;
    }

    return ClipRRect(
      borderRadius: borderRadius!,
      child: image,
    );
  }
}
