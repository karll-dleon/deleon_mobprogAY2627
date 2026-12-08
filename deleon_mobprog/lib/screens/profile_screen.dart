import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/post_item.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _activeTab = 0;
  bool _isFollowing = false;
  int _followersCount = 1250;
  final int _followingCount = 340;

  static const String _profileName = 'Karl De Leon';
  static const String _coverImage = 'assets/images/bora.png';
  static const String _avatarImage = 'assets/images/pfp.png';

  static const List<PostItem> _myProfilePosts = <PostItem>[
    PostItem(
      id: 101,
      author: _profileName,
      dateLabel: 'Dec 6, 2026',
      content:
          'new kicks n fits💸💸',
      likesCount: 148,
      commentsCount: 19,
      sharesCount: 6,
      hasPlaceholder: false,
      avatarPath: _avatarImage,
    ),
    PostItem(
      id: 102,
      author: _profileName,
      dateLabel: 'Nov 29, 2026',
      content:
          'in no particular hurry',
      likesCount: 215,
      commentsCount: 27,
      sharesCount: 11,
      hasPlaceholder: false,
      avatarPath: _avatarImage,
      imagePath: 'assets/images/cubao.png',
    ),
    PostItem(
      id: 103,
      author: _profileName,
      dateLabel: 'Nov 18, 2026',
      content:
          'here n there',
      likesCount: 184,
      commentsCount: 14,
      sharesCount: 8,
      hasPlaceholder: false,
      avatarPath: _avatarImage,
      imagePath: 'assets/images/parqal.png',
    ),
  ];

  static const List<String> _photoItems = <String>[
    'assets/images/edit.png',
    'assets/images/sunset.png',
    'assets/images/back.png',
    'assets/images/rock.png',
    'assets/images/bf.png',
    'assets/images/flatlay.png',
  ];

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
      _followersCount += _isFollowing ? 1 : -1;
    });
  }

  Widget _buildCoverAndAvatar() {
    final Widget coverFallback = Container(
      height: 170.h,
      width: double.infinity,
      color: APP_LIGHT_PRIMARY,
      alignment: Alignment.center,
      child: Icon(Icons.landscape, size: 40.sp, color: APP_PRIMARY),
    );

    final Widget avatarFallback = CircleAvatar(
      radius: 44.r,
      backgroundColor: APP_LIGHT_PRIMARY,
      child: Icon(Icons.person, size: 42.sp, color: APP_PRIMARY),
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        buildAdaptiveImage(
          source: _coverImage,
          width: double.infinity,
          height: 170.h,
          fallback: coverFallback,
        ),
        Positioned(
          left: 16.w,
          bottom: -38.r,
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: const BoxDecoration(
                  color: APP_SURFACE,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: buildAdaptiveImage(
                    source: _avatarImage,
                    width: 88.r,
                    height: 88.r,
                    fallback: avatarFallback,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: APP_BACKGROUND,
                    shape: BoxShape.circle,
                    border: Border.all(color: APP_SURFACE, width: 1.5),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 15.sp,
                    color: APP_TEXT_DARK,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    const List<String> tabs = <String>['Posts', 'About', 'Photos'];

    return Row(
      children: List.generate(tabs.length, (int index) {
        final bool selected = _activeTab == index;
        return Expanded(
          child: InkWell(
            onTap: () => setState(() => _activeTab = index),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 2.5,
                    color: selected ? APP_PRIMARY : Colors.transparent,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: CustomFont(
                text: tabs[index],
                fontSize: 14,
                fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                color: selected ? APP_PRIMARY : APP_TEXT_MUTED,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPostsSection() {
    return Column(
      children: _myProfilePosts
          .map((PostItem post) => PostCard(postItem: post, showCommentBox: true))
          .toList(),
    );
  }

  Widget _buildAboutSection() {
    return Column(
      children: [
        const CustomInformation(
          name: 'Education',
          post: 'National University Manila',
          description: 'BS Information Technology (INF241)',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
          icon: Icon(Icons.school, color: APP_PRIMARY),
        ),
        const CustomInformation(
          name: 'Location',
          post: 'Hagonoy, Bulacan',
          description: 'Bulakenyo',
          icon: Icon(Icons.location_on, color: APP_PRIMARY),
        ),
        const CustomInformation(
          name: 'Interests & Focus',
          post: 'Fashion,Travel & Self-Growth',
          description: 'Live Love Life',
          icon: Icon(Icons.interests, color: APP_PRIMARY),
        ),
      ],
    );
  }

  Widget _buildPhotosSection() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(12.w),
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      children: _photoItems.map((String path) {
        final Widget photoFallback = Container(
          color: APP_LIGHT_PRIMARY,
          alignment: Alignment.center,
          child: Icon(Icons.image, size: 32.sp, color: APP_PRIMARY),
        );

        return ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: buildAdaptiveImage(
            source: path,
            width: double.infinity,
            height: double.infinity,
            fallback: photoFallback,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActiveTabBody() {
    if (_activeTab == 1) {
      return _buildAboutSection();
    }
    if (_activeTab == 2) {
      return _buildPhotosSection();
    }
    return _buildPostsSection();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: APP_SURFACE,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCoverAndAvatar(),
            SizedBox(height: 46.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: _profileName,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: APP_TEXT_DARK,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      CustomFont(
                        text: '$_followersCount',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: APP_TEXT_DARK,
                      ),
                      SizedBox(width: 4.w),
                      const CustomFont(
                        text: 'followers',
                        fontSize: 13,
                        color: APP_TEXT_MUTED,
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.circle, size: 4.sp, color: APP_TEXT_MUTED),
                      SizedBox(width: 8.w),
                      CustomFont(
                        text: '$_followingCount',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: APP_TEXT_DARK,
                      ),
                      SizedBox(width: 4.w),
                      const CustomFont(
                        text: 'following',
                        fontSize: 13,
                        color: APP_TEXT_MUTED,
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          buttonType: _isFollowing ? 'outlined' : 'elevated',
                          buttonName: _isFollowing ? 'Following' : 'Follow',
                          fontColor: _isFollowing ? APP_PRIMARY : APP_SURFACE,
                          backgroundColor: APP_PRIMARY,
                          outlineColor: APP_PRIMARY,
                          onPressed: _toggleFollow,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          fontColor: APP_TEXT_DARK,
                          outlineColor: APP_TEXT_MUTED.withValues(alpha: 0.5),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            const Divider(height: 1),
            _buildTabBar(),
            const Divider(height: 1),
            SizedBox(height: 8.h),
            _buildActiveTabBody(),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}