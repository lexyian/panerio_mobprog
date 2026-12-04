
import 'package:flutter/material.dart';
import '../constant.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/newsfeed_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appBackground,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          Container(
            color: Colors.white,
            child: Column(
              children: [
                SizedBox(
                  height: 225,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        height: 180,
                        child: Image.asset(
                          'assets/images/lex_cover.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        left: 16,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 58,
                            backgroundImage:
                                AssetImage('assets/images/lex_profile.jpg'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Lex Panerio',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: appTextColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'BSIT Mobile and Web Application Student',
                        style: TextStyle(
                          color: appMutedColor,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                const Text(
                                  '1,250',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                const Text(
                                  'Followers',
                                  style: TextStyle(
                                    color: appMutedColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                const Text(
                                  '320',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                const Text(
                                  'Following',
                                  style: TextStyle(
                                    color: appMutedColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              text: 'Edit Profile',
                              icon: Icons.edit,
                              onPressed: () {
                                showMessage('Edit Profile selected');
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomButton(
                              text: 'Add Story',
                              icon: Icons.add,
                              backgroundColor: fbLightPrimary,
                              textColor: fbPrimary,
                              onPressed: () {
                                showMessage('Add Story selected');
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Row(
                  children: [
                    profileTab('Posts', 0),
                    profileTab('About', 1),
                    profileTab('Photos', 2),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (selectedTab == 0) ...[
            const NewsfeedCard(
              name: 'Lex Panerio',
              profileImage: 'assets/images/lex_profile.jpg',
              postImage: 'assets/images/giselle.jpg',
              caption: 'Just sharing this!',
              time: 'Yesterday',
            ),
            const NewsfeedCard(
              name: 'Lex Panerio',
              profileImage: 'assets/images/lex_profile.jpg',
              postImage: 'assets/images/lex_post_one.jpg',
              caption: '.',
              time: '2 days ago',
            ),
          ],
          if (selectedTab == 1)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'About',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: appTextColor,
                    ),
                  ),
                  CustomInfo(
                    icon: Icons.school,
                    title: 'Education',
                    value: 'National University - Manila',
                  ),
                  CustomInfo(
                    icon: Icons.computer,
                    title: 'Course',
                    value: 'BS Information Technology',
                  ),
                  CustomInfo(
                    icon: Icons.location_on,
                    title: 'Location',
                    value: 'Philippines',
                  ),
                  CustomInfo(
                    icon: Icons.favorite,
                    title: 'Interests',
                    value: 'Web Development, Technology, and Design',
                  ),
                ],
              ),
            ),
          if (selectedTab == 2)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                children: [
                  'assets/images/aeri_post_three.jpg',
                  'assets/images/giselle.jpg',
                  'assets/images/lesbihonest.jpg',
                  'assets/images/ae_post_two.jpg',
                  'assets/images/lex_profile.jpg',
                ].map((path) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      path,
                      fit: BoxFit.cover,
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget profileTab(String title, int index) {
    final isSelected = selectedTab == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? fbPrimary : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? fbPrimary : appMutedColor,
              fontWeight:
                  isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
