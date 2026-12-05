
import 'package:flutter/material.dart';
import '../constant.dart';
import '../screens/detail_screen.dart';

class CustomInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  final String? name;
  final String post;
  final String description;
  final String? avatarImage;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  const CustomInfo({
    super.key,
    this.icon = Icons.person,
    this.title = '',
    this.value = '',
    this.name,
    this.post = '',
    this.description = '',
    this.avatarImage,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    if (name == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(
              icon,
              color: fbPrimary,
              size: 24,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: appTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      color: appMutedColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return InkWell(
      onTap: atProfiles
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    userName: name!,
                    postContent: post,
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: imageUrl,
                    profileImageUrl: avatarImage ?? '',
                  ),
                ),
              );
            }
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: avatarImage != null &&
                      avatarImage!.isNotEmpty
                  ? AssetImage(avatarImage!)
                  : null,
              child: avatarImage == null || avatarImage!.isEmpty
                  ? const Icon(Icons.person)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: appTextColor,
                    ),
                  ),
                  Text(
                    description.isNotEmpty ? description : date,
                    style: const TextStyle(
                      color: appMutedColor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.more_horiz,
              color: appMutedColor,
            ),
          ],
        ),
      ),
    );
  }
}
