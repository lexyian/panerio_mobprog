
import 'package:flutter/material.dart';
import '../constant.dart';
import 'custom_info.dart';

class NewsfeedCard extends StatefulWidget {
  final String name;
  final String profileImage;
  final String postImage;
  final String caption;
  final String time;

  const NewsfeedCard({
    super.key,
    required this.name,
    required this.profileImage,
    required this.postImage,
    required this.caption,
    this.time = '2 hrs ago',
  });

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  bool isLiked = false;
  int likeCount = 10;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomInfo(
            name: widget.name,
            post: widget.caption,
            description: widget.time,
            avatarImage: widget.profileImage,
            date: widget.time,
            numOfLikes: likeCount,
            atProfiles: true,
            imageUrl: widget.postImage,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(widget.caption),
          ),
          const SizedBox(height: 10),
          Image.asset(
            widget.postImage,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Image could not be loaded. Check the asset filename.',
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: fbPrimary,
                  size: 17,
                ),
                const SizedBox(width: 5),
                Text('$likeCount'),
                const Spacer(),
                const Text('Comments'),
              ],
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: toggleLike,
                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_outlined,
                    color: isLiked ? fbPrimary : fbLightPrimary,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked ? fbPrimary : fbLightPrimary,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () => showMessage('Comment button tapped'),
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: fbLightPrimary,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: fbLightPrimary),
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () => showMessage('Share button tapped'),
                  icon: const Icon(
                    Icons.share_outlined,
                    color: fbLightPrimary,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: fbLightPrimary),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
