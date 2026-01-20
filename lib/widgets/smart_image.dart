import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/constants/app_colors.dart';

/// Smart image widget that handles both local asset images and network URLs
/// Automatically detects if the imageUrl is a local asset path or a network URL
class SmartImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const SmartImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  /// Check if the URL is a local asset path
  bool get isLocalAsset => imageUrl.startsWith('assets/');

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    if (isLocalAsset) {
      // Load from local assets
      imageWidget = Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _errorWidget(),
      );
    } else {
      // Load from network
      imageWidget = CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => _placeholderWidget(),
        errorWidget: (context, url, error) => _errorWidget(),
      );
    }

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }

  Widget _placeholderWidget() {
    return Container(
      width: width,
      height: height,
      color: AppColors.surfaceGray,
      child: const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primaryBlue,
        ),
      ),
    );
  }

  Widget _errorWidget() {
    return Container(
      width: width,
      height: height,
      color: AppColors.surfaceGray,
      child: const Icon(
        Icons.local_parking,
        size: 30,
        color: AppColors.textLight,
      ),
    );
  }
}
