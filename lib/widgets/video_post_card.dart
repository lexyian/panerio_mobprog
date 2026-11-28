import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../constant.dart';

class VideoPostCard extends StatefulWidget {
  const VideoPostCard({super.key});

  @override
  State<VideoPostCard> createState() => _VideoPostCardState();
}

class _VideoPostCardState extends State<VideoPostCard> {
  late VideoPlayerController controller;

  bool isLiked = false;
  int likeCount = 36;
  String? videoError;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(
      'assets/videos/anyalise.mp4',
    );

    initializeVideo();
  }

  Future<void> initializeVideo() async {
    try {
      await controller.initialize();

      if (mounted) {
        setState(() {});
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          videoError = error.toString();
        });
      }
    }
  }

  Future<void> toggleVideo() async {
    if (!controller.value.isInitialized) return;

    if (controller.value.isPlaying) {
      await controller.pause();
    } else {
      await controller.play();
    }

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
              backgroundImage: AssetImage('assets/images/icon.jpg'),
            ),
            title: Text(
              'Lex Panerio',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('1 hr ago'),
            trailing: Icon(Icons.more_horiz),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
             'I think it symbolizes how they were out of sync throughout the show at first, but finally reconciled in this episode, while Elise was still always one step ahead.',
            ),
          ),

          const SizedBox(height: 10),

          if (videoError != null)
            Container(
              height: 220,
              width: double.infinity,
              color: Colors.black,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'Unable to load video. Please check the video file.',
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            )
          else if (!controller.value.isInitialized)
            const SizedBox(
              height: 220,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else
            Column(
              children: [
               AspectRatio(
  aspectRatio: controller.value.aspectRatio,
  child: Stack(
    alignment: Alignment.center,
    children: [
      VideoPlayer(controller),

      if (!controller.value.isPlaying)
        GestureDetector(
          onTap: toggleVideo,
          child: Container(
            color: Colors.transparent,
            alignment: Alignment.center,
            child: const Icon(
              Icons.play_circle_fill,
              color: Colors.white,
              size: 65,
            ),
          ),
        ),

      if (controller.value.isPlaying)
        Positioned.fill(
          child: GestureDetector(
            onTap: toggleVideo,
            behavior: HitTestBehavior.opaque,
          ),
        ),
    ],
  ),
),
                VideoProgressIndicator(
                  controller,
                  allowScrubbing: true,
                  colors: const VideoProgressColors(
                    playedColor: fbPrimary,
                    bufferedColor: Colors.grey,
                    backgroundColor: Colors.black12,
                  ),
                ),
              ],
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