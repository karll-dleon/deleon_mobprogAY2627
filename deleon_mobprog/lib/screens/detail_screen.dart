import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likesCount;
  bool _hasLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _incrementLikes() {
    setState(() {
      _likesCount += 1;
      _hasLiked = true;
    });
  }

  Widget _buildHeaderImage() {
    if (widget.imageUrl.trim().isEmpty) {
      return SizedBox(height: 8.h);
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: buildAdaptiveImage(
        source: widget.imageUrl,
        width: double.infinity,
        height: 220.h,
        fallback: Container(
          height: 180.h,
          width: double.infinity,
          color: APP_LIGHT_PRIMARY,
          alignment: Alignment.center,
          child: Icon(
            Icons.image_not_supported_outlined,
            size: 36.sp,
            color: APP_PRIMARY,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    final Widget fallbackAvatar = CircleAvatar(
      radius: 22.r,
      backgroundColor: APP_LIGHT_PRIMARY,
      child: Icon(Icons.person, size: 22.sp, color: APP_PRIMARY),
    );

    if (widget.profileImageUrl.trim().isEmpty) {
      return fallbackAvatar;
    }

    return ClipOval(
      child: buildAdaptiveImage(
        source: widget.profileImageUrl,
        width: 44.r,
        height: 44.r,
        fallback: fallbackAvatar,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color actionColor = _hasLiked ? APP_PRIMARY : APP_TEXT_DARK;

    return Scaffold(
      backgroundColor: APP_SURFACE,
      appBar: AppBar(
        backgroundColor: APP_SURFACE,
        foregroundColor: APP_TEXT_DARK,
        elevation: 0.5,
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: APP_TEXT_DARK,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderImage(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                children: [
                  _buildProfileAvatar(),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: APP_TEXT_DARK,
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: 12,
                              color: APP_TEXT_MUTED,
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.public,
                              size: 14.sp,
                              color: APP_TEXT_MUTED,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.more_horiz, color: APP_TEXT_MUTED, size: 22.sp),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: CustomFont(
                text: widget.postContent,
                fontSize: 15,
                color: APP_TEXT_DARK,
              ),
            ),
            SizedBox(height: 20.h),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _incrementLikes,
                    icon: Icon(
                      _hasLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      size: 18.sp,
                      color: actionColor,
                    ),
                    label: CustomFont(
                      text: '$_likesCount',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: actionColor,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      size: 18.sp,
                      color: APP_TEXT_DARK,
                    ),
                    label: const CustomFont(
                      text: 'Comment',
                      fontSize: 13,
                      color: APP_TEXT_DARK,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.share_outlined,
                      size: 18.sp,
                      color: APP_TEXT_DARK,
                    ),
                    label: const CustomFont(
                      text: 'Share',
                      fontSize: 13,
                      color: APP_TEXT_DARK,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
          ],
        ),
      ),
    );
  }
}