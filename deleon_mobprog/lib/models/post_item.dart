import 'package:flutter/foundation.dart';

class PostItem {
  const PostItem({
    required this.id,
    required this.author,
    required this.dateLabel,
    required this.content,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
    required this.hasPlaceholder,
    this.avatarPath = '',
    this.imagePath = '',
    this.placeholderLabel = 'PBB Collab 3.0 Media Placeholder',
  });

  final int id;
  final String author;
  final String dateLabel;
  final String content;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool hasPlaceholder;
  final String avatarPath;
  final String imagePath;
  final String placeholderLabel;
}

class LivePostsStore {
  LivePostsStore._();

  static final ValueNotifier<List<PostItem>> postsNotifier =
      ValueNotifier<List<PostItem>>(List<PostItem>.from(kSamplePosts));

  static String _formatCurrentDate(DateTime now) {
    const List<String> months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  static void addPost({
    required String author,
    required String content,
    String avatarPath = '',
    String imagePath = '',
    String? dateLabel,
  }) {
    final String trimmedContent = content.trim();
    if (trimmedContent.isEmpty) {
      return;
    }

    final List<PostItem> current = postsNotifier.value;
    final String resolvedAuthor =
        author.trim().isEmpty ? 'Karl De Leon' : author.trim();
    final String resolvedDate = (dateLabel == null || dateLabel.trim().isEmpty)
        ? _formatCurrentDate(DateTime.now())
        : dateLabel.trim();
    final String trimmedMedia = imagePath.trim();

    final PostItem newPost = PostItem(
      id: current.length + 1,
      author: resolvedAuthor,
      dateLabel: resolvedDate,
      content: trimmedContent,
      likesCount: 0,
      commentsCount: 0,
      sharesCount: 0,
      hasPlaceholder: false,
      avatarPath: avatarPath.trim(),
      imagePath: trimmedMedia,
    );

    postsNotifier.value = <PostItem>[newPost, ...current];
  }
}

const List<PostItem> kSamplePosts = [
  PostItem(
    id: 1,
    author: 'Kuya (Big Brother)',
    dateLabel: 'Nov 26, 2026',
    content:
        'Day 34 inside the new house at ELJ Communications Center—stay focused on your tasks and respect one another.',
    likesCount: 4820,
    commentsCount: 390,
    sharesCount: 215,
    hasPlaceholder: false,
    avatarPath: 'assets/images/kuya.png',
  ),
  PostItem(
    id: 2,
    author: 'Allen',
    dateLabel: 'Nov 26, 2026',
    content:
        'Grabe ang birthday surprise at party para sa akin! Maraming salamat sa lahat ng bumati at nagpadala ng mensahe.',
    likesCount: 3190,
    commentsCount: 274,
    sharesCount: 98,
    hasPlaceholder: true,
    avatarPath: 'assets/images/allen.png',
    imagePath: 'assets/images/allen_birthday.png',
    placeholderLabel: 'Allen Birthday Celebration Photo Placeholder',
  ),
  PostItem(
    id: 3,
    author: 'Lexi Gonzales',
    dateLabel: 'Nov 23, 2026',
    content:
        'Bagong pasok sa Bahay ni Kuya! Exciting na makilala ang lahat ng Kapamilya at Kapuso housemates.',
    likesCount: 2740,
    commentsCount: 210,
    sharesCount: 132,
    hasPlaceholder: true,
    avatarPath: 'assets/images/lexi.png',
    imagePath: 'assets/images/lexi_house_entry.png',
    placeholderLabel: 'Lexi Gonzales House Entry Placeholder',
  ),
  PostItem(
    id: 4,
    author: 'Eugene Reggio',
    dateLabel: 'Nov 25, 2026',
    content:
        'Fun swapping Korean phrases with Gehlee while preparing for our weekly challenges.',
    likesCount: 1950,
    commentsCount: 145,
    sharesCount: 64,
    hasPlaceholder: false,
    avatarPath: 'assets/images/eugene.png',
  ),
  PostItem(
    id: 5,
    author: 'Gehlee Dangca',
    dateLabel: 'Nov 25, 2026',
    content:
        'Pinoy Street Swag makeover time! Ang kulit ng rampa ng lahat para sa fourth weekly task.',
    likesCount: 3610,
    commentsCount: 302,
    sharesCount: 188,
    hasPlaceholder: true,
    avatarPath: 'assets/images/gehlee.png',
    imagePath: 'assets/images/gehlee_street_swag.png',
    placeholderLabel: 'Pinoy Street Swag Task Placeholder',
  ),
  PostItem(
    id: 6,
    author: 'Jeo',
    dateLabel: 'Nov 26, 2026',
    content:
        'Binuhos ang effort sa paggawa ng birthday cake para kay Allen—sana nagustuhan mo bro!',
    likesCount: 1840,
    commentsCount: 119,
    sharesCount: 52,
    hasPlaceholder: false,
    avatarPath: 'assets/images/jeo.png',
  ),
  PostItem(
    id: 7,
    author: 'Race Matias',
    dateLabel: 'Nov 23, 2026',
    content:
        'New chapter unlocked inside the Big Brother house. Ready to give my best in every task.',
    likesCount: 2230,
    commentsCount: 164,
    sharesCount: 77,
    hasPlaceholder: true,
    avatarPath: 'assets/images/race.png',
    imagePath: 'assets/images/race_matias_intro.png',
    placeholderLabel: 'Race Matias Intro Card Placeholder',
  ),
  PostItem(
    id: 8,
    author: 'Victoria Vargas',
    dateLabel: 'Nov 24, 2026',
    content:
        'Adjusting to house life and getting to know everyone’s routines and styles.',
    likesCount: 1690,
    commentsCount: 96,
    sharesCount: 41,
    hasPlaceholder: false,
    avatarPath: 'assets/images/victoria.png',
  ),
  PostItem(
    id: 9,
    author: 'Raheel',
    dateLabel: 'Nov 24, 2026',
    content:
        'Heart-to-heart talk with Kuya reminded me why I joined this journey. Laban lang!',
    likesCount: 2480,
    commentsCount: 183,
    sharesCount: 89,
    hasPlaceholder: false,
    avatarPath: 'assets/images/raheel.png',
  ),
  PostItem(
    id: 10,
    author: 'PBB Collab 3.0 Updates',
    dateLabel: 'Nov 22, 2026',
    content:
        'Catch daily episodes and iWant PBB Extra as five new housemates bring the house roster to 20.',
    likesCount: 5410,
    commentsCount: 428,
    sharesCount: 310,
    hasPlaceholder: true,
    avatarPath: 'assets/images/pbb.png',
    imagePath: 'assets/images/pbb_collab_update_banner.png',
    placeholderLabel: 'PBB Collab 3.0 Official Update Banner Placeholder',
  ),
];