import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<String> names = [
    'Steve Rogers',
    'Tony Stark',
    'Peter Parker',
    'Bruce Banner',
    'Thor Odinson',
    'Natasha Romanoff',
    'Clint Barton',
    'Wanda Maximoff',
    'Stephen Strange',
    'Sam Wilson',
  ];

  static const List<String> posts = [
    'Enjoying the beautiful view!',
    'Check out my new car!',
    'Exploring the city today.',
    'Taking a break from work.',
    'Greetings from the mountains!',
    'Coffee before another mission.',
    'Spending time with nature.',
    'Enjoying a peaceful afternoon.',
    'Exploring new places.',
    'Never stop believing in yourself.',
  ];

  static const List<String> images = [
    'https://picsum.photos/id/1018/800/500',
    'https://picsum.photos/id/111/800/500',
    'https://picsum.photos/id/1011/800/500',
    'https://picsum.photos/id/1035/800/500',
    'https://picsum.photos/id/1015/800/500',
    'https://picsum.photos/id/1060/800/500',
    'https://picsum.photos/id/1043/800/500',
    'https://picsum.photos/id/1025/800/500',
    'https://picsum.photos/id/1039/800/500',
    'https://picsum.photos/id/1040/800/500',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: 10,
      itemBuilder: (context, index) {
        return NewsfeedCard(
          userName: names[index],
          postContent: posts[index],
          date: '${index + 1} hours ago',
          numOfLikes: (index + 1) * 100,
          hasImage: true,
          imagePath: images[index],
        );
      },
    );
  }
}
