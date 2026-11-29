
import 'package:flutter/material.dart';
import '../constant.dart';

class AppNotification extends StatelessWidget {
  final String name;
  final String message;
  final String date;
  final String? profileImage;
  final bool isRead;

  const AppNotification({
    super.key,
    required this.name,
    required this.message,
    required this.date,
    this.profileImage,
    this.isRead = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isRead ? Colors.white : fbLightPrimary.withValues(alpha: 0.35),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: fbLightPrimary,
            backgroundImage:
                profileImage != null && profileImage!.isNotEmpty
                    ? AssetImage(profileImage!)
                    : null,
            child: profileImage == null || profileImage!.isEmpty
                ? const Icon(
                    Icons.person,
                    color: fbSecondary,
                    size: 30,
                  )
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: appTextColor,
                      fontSize: 14,
                    ),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(text: ' $message'),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  date,
                  style: const TextStyle(
                    color: appMutedColor,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (!isRead)
            Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: fbPrimary,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
