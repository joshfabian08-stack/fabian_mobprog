import 'package:flutter/material.dart';
import 'detail_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool showUnread = false;

  final List<Map<String, dynamic>> notifications = [
    {
      'name': 'Victor Von Doom',
      'description': 'posted a new photo.',
      'date': '2 minutes ago',
      'image': 'lib/assets/images/doom.png',
      'likes': 2000,
      'unread': true,
    },
    {
      'name': 'Tony Stark',
      'description': 'shared a new photo.',
      'date': '15 minutes ago',
      'image': 'lib/assets/images/tony.png',
      'likes': 3000,
      'unread': true,
    },
    {
      'name': 'Steve Rogers',
      'description': 'posted a new update.',
      'date': '2 hours ago',
      'image': 'lib/assets/images/steve.png',
      'likes': 10,
      'unread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final visibleNotifications = notifications
        .where((item) => !showUnread || item['unread'] == true)
        .toList();

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter Buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                filterButton('All', !showUnread, () {
                  setState(() {
                    showUnread = false;
                  });
                }),
                const SizedBox(width: 10),
                filterButton('Unread', showUnread, () {
                  setState(() {
                    showUnread = true;
                  });
                }),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                if (visibleNotifications.any((item) => item['unread'] == true))
                  sectionTitle('New'),
                ...visibleNotifications
                    .where((item) => item['unread'] == true)
                    .map((item) => notificationCard(item)),
                if (visibleNotifications.any((item) => item['unread'] == false))
                  sectionTitle('Earlier'),
                ...visibleNotifications
                    .where((item) => item['unread'] == false)
                    .map((item) => notificationCard(item)),
                if (visibleNotifications.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(30),
                    child: Center(
                      child: Text(
                        'No unread notifications',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // All and Unread Buttons
  Widget filterButton(
    String text,
    bool selected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE7F0FF) : const Color(0xFFF0F2F5),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? const Color(0xFF1877F2) : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Section Titles
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  // Clickable Notification Card
  Widget notificationCard(Map<String, dynamic> item) {
    return Material(
      color: item['unread'] ? const Color(0xFFE7F0FF) : Colors.white,
      child: InkWell(
        onTap: () {
          setState(() {
            item['unread'] = false;
          });

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                name: item['name'],
                date: item['date'],
                image: item['image'],
                likes: item['likes'],
                description: item['description'],
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          child: Row(
            children: [
              // Profile Picture
              Stack(
                children: [
                  ClipOval(
                    child: Image.asset(
                      item['image'],
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const CircleAvatar(
                          radius: 36,
                          backgroundColor: Color(0xFFDCE7F5),
                          child: Icon(
                            Icons.person,
                            size: 36,
                            color: Color(0xFF1877F2),
                          ),
                        );
                      },
                    ),
                  ),

                  // Small Notification Icon
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1877F2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.notifications,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 14),

              // Notification Information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text: '${item['name']} ',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: item['description'],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item['date'],
                      style: TextStyle(
                        fontSize: 13,
                        color: item['unread']
                            ? const Color(0xFF1877F2)
                            : Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Blue Unread Indicator
              if (item['unread'])
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(left: 8),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1877F2),
                    shape: BoxShape.circle,
                  ),
                ),

              const SizedBox(width: 12),

              const Icon(
                Icons.more_horiz,
                color: Colors.black87,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
