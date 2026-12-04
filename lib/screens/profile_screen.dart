import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/custom_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const background = Color(0xFF18191A);
  static const surface = Color(0xFF242526);
  static const buttonColor = Color(0xFF3A3B3C);
  static const facebookBlue = Color(0xFF0866FF);
  static const secondaryText = Color(0xFFB0B3B8);

  final String profileName = 'Joshua Fabian';
  final String profileImage = 'assets/images/profile.jpg';

  int followers = 1500;
  int following = 350;
  bool isFollowing = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: background,
        cardColor: surface,
        colorScheme: const ColorScheme.dark(
          primary: facebookBlue,
          surface: surface,
          onSurface: Colors.white,
        ),
      ),
      child: DefaultTabController(
        length: 3,
        child: Container(
          color: background,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1250,
              ),
              child: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverToBoxAdapter(
                      child: Container(
                        color: surface,
                        child: Column(
                          children: [
                            buildCover(),
                            buildProfile(),
                          ],
                        ),
                      ),
                    ),
                  ];
                },
                body: Column(
                  children: [
                    Container(
                      color: surface,
                      child: const TabBar(
                        labelColor: facebookBlue,
                        unselectedLabelColor: secondaryText,
                        indicatorColor: facebookBlue,
                        indicatorWeight: 3,
                        tabs: [
                          Tab(text: 'Posts'),
                          Tab(text: 'About'),
                          Tab(text: 'Photos'),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          buildPosts(),
                          buildAbout(),
                          buildPhotos(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // COVER PHOTO
  Widget buildCover() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: double.infinity,
          height: constraints.maxWidth > 700 ? 350 : 190,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(10),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF333333),
                Color(0xFF333333),
                Color(0xFF18191A),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                bottom: 16,
                right: 20,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    showMessage('Add cover photo');
                  },
                  icon: const Icon(
                    Icons.camera_alt,
                    size: 18,
                  ),
                  label: const Text('Add cover photo'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // PROFILE PICTURE
  Widget buildAvatar(double size) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: surface,
      ),
      child: ClipOval(
        child: CustomImage(
          image: profileImage,
          width: size,
          height: size,
        ),
      ),
    );
  }

  // PROFILE INFORMATION
  Widget buildProfile() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final desktop = constraints.maxWidth > 900;

          final information = Column(
            crossAxisAlignment: desktop
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Text(
                profileName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                '1K friends',
                style: TextStyle(
                  color: secondaryText,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                '$followers Followers • $following Following',
                style: const TextStyle(
                  color: secondaryText,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                '📍 Pasig · National University Philippines',
                textAlign: desktop
                    ? TextAlign.left
                    : TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          );

          if (desktop) {
            return Row(
              children: [
                buildAvatar(165),
                const SizedBox(width: 20),
                Expanded(child: information),
                const SizedBox(width: 15),
                Flexible(child: buildButtons()),
              ],
            );
          }

          return Column(
            children: [
              buildAvatar(120),
              const SizedBox(height: 12),
              information,
              const SizedBox(height: 15),
              buildButtons(),
            ],
          );
        },
      ),
    );
  }

  // CUSTOM BUTTONS
  Widget buildButtons() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        CustomButton(
          buttonName: '+ Add to story',
          buttonType: 'filled',
          onPressed: () {
            showMessage('Add to story');
          },
        ),

        CustomButton(
          buttonName: 'Edit profile',
          onPressed: () {
            showMessage('Edit profile');
          },
        ),

        CustomButton(
          buttonName: isFollowing ? 'Following' : 'Follow',
          onPressed: () {
            setState(() {
              isFollowing = !isFollowing;
              followers += isFollowing ? 1 : -1;
            });
          },
        ),

        CustomButton(
          buttonName: 'Message',
          onPressed: () {
            showMessage('Message');
          },
        ),
      ],
    );
  }

  // PERSONAL DETAILS
  Widget personalDetails() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal details',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          detail(
            Icons.location_on_outlined,
            'Lives in Pasig',
          ),

          detail(
            Icons.home_outlined,
            'From Pasig',
          ),

          detail(
            Icons.cake_outlined,
            'August 28, 2000',
          ),

          detail(
            Icons.person_outline,
            'Male',
          ),

          const Divider(color: buttonColor),

          const Text(
            'Education',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          detail(
            Icons.school_outlined,
            'National University Philippines',
          ),

          detail(
            Icons.school_outlined,
            'Peniel Integrated Christian Academy of Rizal, Inc.',
          ),

          detail(
            Icons.computer,
            'BS Information Technology',
          ),

          detail(
            Icons.code,
            'Mobile and Web Applications',
          ),

          const Divider(color: buttonColor),

          const Text(
            'Hobbies',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          detail(Icons.music_note, 'Playing guitar'),
          detail(Icons.sports_esports, 'Gaming'),
          detail(Icons.code, 'Programming'),
        ],
      ),
    );
  }

  Widget detail(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(
            icon,
            color: secondaryText,
            size: 24,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // CREATE POST
  Widget createPost() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipOval(
                child: CustomImage(
                  image: profileImage,
                  width: 42,
                  height: 42,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    "What's on your mind?",
                    style: TextStyle(
                      color: secondaryText,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          const Divider(color: buttonColor),
          const SizedBox(height: 8),

          Wrap(
            spacing: 20,
            runSpacing: 10,
            alignment: WrapAlignment.spaceAround,
            children: [
              postAction(
                Icons.videocam,
                'Live video',
                Colors.red,
              ),

              postAction(
                Icons.photo_library,
                'Photo/video',
                Colors.green,
              ),

              postAction(
                Icons.flag,
                'Life update',
                Colors.lightBlue,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget postAction(
    IconData icon,
    String label,
    Color color,
  ) {
    return InkWell(
      onTap: () => showMessage(label),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),

          const SizedBox(width: 6),

          Text(
            label,
            style: const TextStyle(
              color: secondaryText,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE NEWSFEED CARDS
  Widget postList() {
    return Column(
      children: [
        createPost(),

        const SizedBox(height: 15),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Posts',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 10),

        NewsfeedCard(
          userName: profileName,
          postContent: 'Another day of learning Flutter!',
          date: '2 hours ago',
          numOfLikes: 120,
          hasImage: false,
        ),

        const SizedBox(height: 10),

        NewsfeedCard(
          userName: profileName,
          postContent: 'Enjoying music and playing guitar.',
          date: 'Yesterday',
          numOfLikes: 85,
          hasImage: false,
        ),

        const SizedBox(height: 10),

        NewsfeedCard(
          userName: profileName,
          postContent: 'Working on my mobile application project.',
          date: '2 days ago',
          numOfLikes: 95,
          hasImage: false,
        ),
      ],
    );
  }

  // POSTS TAB
  Widget buildPosts() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: constraints.maxWidth > 750
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: personalDetails(),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      flex: 6,
                      child: postList(),
                    ),
                  ],
                )
              : Column(
                  children: [
                    personalDetails(),
                    const SizedBox(height: 15),
                    postList(),
                  ],
                ),
        );
      },
    );
  }

  // ABOUT TAB USING CUSTOMINFO
  Widget buildAbout() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'About me',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        CustomInfo(
          name: 'Education',
          post: 'National University Philippines',
          description: 'BS Information Technology',
          avatarImage: profileImage,
        ),

        CustomInfo(
          name: 'Specialization',
          post: 'Mobile and Web Applications',
          description: 'Mobile and web application development.',
          avatarImage: profileImage,
        ),

        CustomInfo(
          name: 'Previous School',
          post: 'Peniel Integrated Christian Academy of Rizal',
          description: 'Previous education',
          avatarImage: profileImage,
        ),

        CustomInfo(
          name: 'Location',
          post: 'Pasig City',
          description: 'Philippines',
          avatarImage: profileImage,
        ),

        CustomInfo(
          name: 'Hobbies',
          post: 'Music and Gaming',
          description: 'Playing guitar, gaming, and programming.',
          avatarImage: profileImage,
        ),
      ],
    );
  }

  // PHOTOS TAB USING GRIDVIEW
  Widget buildPhotos() {
    final List<String> photos = [
      profileImage,
      'https://picsum.photos/seed/joshua1/400/400',
      'https://picsum.photos/seed/joshua2/400/400',
      'https://picsum.photos/seed/joshua3/400/400',
      'https://picsum.photos/seed/joshua4/400/400',
      'https://picsum.photos/seed/joshua5/400/400',
      'https://picsum.photos/seed/joshua6/400/400',
      'https://picsum.photos/seed/joshua7/400/400',
      'https://picsum.photos/seed/joshua8/400/400',
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: photos.length,
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount:
                constraints.maxWidth > 750 ? 4 : 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomImage(
                image: photos[index],
              ),
            );
          },
        );
      },
    );
  }
}