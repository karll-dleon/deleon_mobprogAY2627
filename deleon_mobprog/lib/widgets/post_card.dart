import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/post_item.dart';
import '../screens/detail_screen.dart';
import 'custom_info.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.postItem,
    this.showCommentBox = false,
  });

  final PostItem postItem;
  final bool showCommentBox;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.postItem.likesCount;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });
  }

  void _openDetailScreen() {
    final PostItem item = widget.postItem;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => DetailScreen(
          userName: item.author,
          postContent: item.content,
          date: item.dateLabel,
          numOfLikes: _likes,
          imageUrl: item.imagePath,
          profileImageUrl: item.avatarPath,
        ),
      ),
    );
  }

  Widget _buildAvatar(PostItem item) {
    final Widget fallbackAvatar = CircleAvatar(
      radius: 18.r,
      backgroundColor: APP_LIGHT_PRIMARY,
      child: Icon(Icons.person, color: APP_PRIMARY, size: 20.sp),
    );

    if (item.avatarPath.trim().isEmpty) {
      return fallbackAvatar;
    }

    return ClipOval(
      child: buildAdaptiveImage(
        source: item.avatarPath,
        width: 36.r,
        height: 36.r,
        fallback: fallbackAvatar,
      ),
    );
  }

  Widget _buildPlaceholderBox(String label) {
    return Container(
      height: 160.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: APP_BACKGROUND,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: APP_TEXT_MUTED.withValues(alpha: 0.4)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 36.sp, color: APP_PRIMARY),
          SizedBox(height: 6.h),
          CustomFont(
            text: label,
            fontSize: 12,
            fontStyle: FontStyle.italic,
            color: APP_TEXT_MUTED,
          ),
        ],
      ),
    );
  }

  Widget _buildPostMedia(PostItem item) {
    final Widget fallbackMedia = item.hasPlaceholder
        ? _buildPlaceholderBox(item.placeholderLabel)
        : const SizedBox.shrink();

    if (item.imagePath.trim().isEmpty) {
      return fallbackMedia;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: buildAdaptiveImage(
        source: item.imagePath,
        width: double.infinity,
        height: 180.h,
        fallback: fallbackMedia,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final PostItem item = widget.postItem;
    final Widget mediaWidget = _buildPostMedia(item);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      color: APP_SURFACE,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        onTap: _openDetailScreen,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAvatar(item),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: item.author,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: APP_TEXT_DARK,
                        ),
                        CustomFont(
                          text: item.dateLabel,
                          fontSize: 12,
                          color: APP_TEXT_MUTED,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.more_horiz, color: APP_TEXT_MUTED, size: 20.sp),
                ],
              ),
              SizedBox(height: 10.h),
              CustomFont(
                text: item.content,
                fontSize: 14,
                color: APP_TEXT_DARK,
              ),
              if (mediaWidget is! SizedBox) ...[
                SizedBox(height: 10.h),
                mediaWidget,
              ],
              SizedBox(height: 10.h),
              const Divider(height: 1),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      size: 18.sp,
                      color: _isLiked ? APP_PRIMARY : APP_TEXT_MUTED,
                    ),
                    label: CustomFont(
                      text: '$_likes',
                      fontSize: 13,
                      color: _isLiked ? APP_PRIMARY : APP_TEXT_MUTED,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 17.sp,
                        color: APP_TEXT_MUTED,
                      ),
                      SizedBox(width: 4.w),
                      CustomFont(
                        text: '${item.commentsCount} Comment',
                        fontSize: 13,
                        color: APP_TEXT_MUTED,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.share_outlined,
                        size: 17.sp,
                        color: APP_TEXT_MUTED,
                      ),
                      SizedBox(width: 4.w),
                      CustomFont(
                        text: '${item.sharesCount} Share',
                        fontSize: 13,
                        color: APP_TEXT_MUTED,
                      ),
                    ],
                  ),
                ],
              ),
              if (widget.showCommentBox) ...[
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: APP_BACKGROUND,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: const CustomFont(
                    text: 'Write a comment...',
                    fontSize: 12,
                    color: APP_TEXT_MUTED,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}