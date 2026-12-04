import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

bool _isNetworkSource(String path) {
  final String lower = path.trim().toLowerCase();
  return lower.startsWith('http://') || lower.startsWith('https://');
}

Widget buildAdaptiveImage({
  required String source,
  required double width,
  required double height,
  required Widget fallback,
  BoxFit fit = BoxFit.cover,
}) {
  final String trimmed = source.trim();
  if (trimmed.isEmpty) {
    return fallback;
  }

  if (_isNetworkSource(trimmed)) {
    return Image.network(
      trimmed,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }

  return Image.asset(
    trimmed,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (context, error, stackTrace) => fallback,
  );
}

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;

  Widget _buildLeadingVisual() {
    final Widget fallbackIcon =
        icon ?? Icon(Icons.info_outline, size: 24.sp, color: APP_PRIMARY);

    if (imageUrl.trim().isEmpty) {
      return fallbackIcon;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: buildAdaptiveImage(
        source: imageUrl,
        width: 40.w,
        height: 40.w,
        fallback: fallbackIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: APP_SURFACE,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: APP_TEXT_MUTED.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeadingVisual(),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(text: name, fontSize: 12, color: APP_TEXT_MUTED),
                SizedBox(height: 2.h),
                CustomFont(
                  text: post,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: APP_TEXT_DARK,
                ),
                SizedBox(height: 2.h),
                CustomFont(
                  text: description,
                  fontSize: 12,
                  color: APP_TEXT_MUTED,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
