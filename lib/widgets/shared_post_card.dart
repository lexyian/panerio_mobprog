
import 'package:flutter/material.dart';
import '../constant.dart';

class SharedPostCard extends StatefulWidget {
  const SharedPostCard({super.key});

  @override
  State<SharedPostCard> createState() => _SharedPostCardState();
}

class _SharedPostCardState extends State<SharedPostCard> {
  bool isLiked = false;
  int likeCount = 18;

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
          const ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/images/kari_icon.jpg'),
            ),
            title: Text(
              'Atari Bluu',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Shared a post · 3 hrs ago'),
            trailing: Icon(Icons.more_horiz),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
             'Erika Kirk dressing up as Charlie Kirk for Halloween... what stage of grief is this?',
            ),
          ),

          const SizedBox(height: 12),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/win_icon.jpg'),
                  ),
                  title: Text(
                    'River Niccolo Silvestri',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('Original post'),
                ),

                Image.asset(
                  'assets/images/erika kirk.jpg',
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('Image could not be loaded.'),
                    );
                  },
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            child: Row(
              children: [
                const Icon(Icons.thumb_up, color: fbPrimary, size: 17),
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
                    isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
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
