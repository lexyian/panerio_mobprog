import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/shared_post_card.dart';
import '../widgets/video_post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0F2F5),
      child: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 20),
        children: const [
          VideoPostCard(),
          SharedPostCard(),
          NewsfeedCard(
            name: 'Lex Panerio',
            profileImage: 'assets/images/icon.jpg',
            postImage: 'assets/images/post 2.jpg',
            caption: 'Just sharing this!',
            time: 'Yesterday',
          ),
          NewsfeedCard(
            name: 'Lex Panerio',
            profileImage: 'assets/images/icon.jpg',
            postImage: 'assets/images/win_icon.jpg',
            caption: 'Another day, another post.',
            time: '2 days ago',
          ),
        ],
      ),
    );
  }
}