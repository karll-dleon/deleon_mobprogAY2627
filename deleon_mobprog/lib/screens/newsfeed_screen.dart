import 'package:flutter/material.dart';
import '../models/post_item.dart';
import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: kSamplePosts.length,
      itemBuilder: (BuildContext context, int index) {
        return PostCard(postItem: kSamplePosts[index]);
      },
    );
  }
}
