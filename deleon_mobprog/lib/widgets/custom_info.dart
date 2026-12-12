import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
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
    this.icon = const Icon(Icons.person, color: APP_PRIMARY),
    this.date = '',
    this.numOfLikes = 0,
    this.postImageUrl = '',
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget icon;
  final String date;
  final int numOfLikes;
  final String postImageUrl;
  final bool atProfile;

  Widget _buildLeadingVisual() {
    final Widget fallbackIcon = CircleAvatar(
      radius: 20.r,
      backgroundColor: APP_LIGHT_PRIMARY,
      child: icon,
    );

    if (imageUrl.trim().isEmpty) {
      return fallbackIcon;
    }

    return ClipOval(
      child: buildAdaptiveImage(
        source: imageUrl,
        width: 40.r,
        height: 40.r,
        fallback: fallbackIcon,
      ),
    );
  }

  void _handleTap(BuildContext context) {
    if (atProfile) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => DetailScreen(
          userName: name,
          postContent: description.isNotEmpty ? description : post,
          date: date.isNotEmpty ? date : 'Dec 11, 2026',
          numOfLikes: numOfLikes,
          imageUrl: postImageUrl,
          profileImageUrl: imageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _handleTap(context),
      child: Container(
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
                  CustomFont(
                    text: name,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: APP_TEXT_DARK,
                  ),
                  SizedBox(height: 2.h),
                  CustomFont(
                    text: 'Posted: $post',
                    fontSize: 13,
                    color: APP_TEXT_DARK,
                  ),
                  SizedBox(height: 2.h),
                  CustomFont(
                    text: description,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: APP_TEXT_MUTED,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    CustomFont(
                      text: date,
                      fontSize: 11,
                      color: APP_TEXT_MUTED,
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.more_horiz, color: APP_TEXT_MUTED, size: 18.sp),
          ],
        ),
      ),
    );
  }
}