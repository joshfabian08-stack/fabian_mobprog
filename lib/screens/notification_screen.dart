import 'package:flutter/material.dart';
import '../widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
    'Bucky Barnes',
    'Scott Lang',
    'Carol Danvers',
    'Nick Fury',
    'Loki Laufeyson',
    'Vision',
    'T Challa',
    'James Rhodes',
    'Hope Van Dyne',
    'Shuri',
  ];

  static const List<String> actions = [
    'Liked your post',
    'Commented on your post',
    'Shared your post',
    'Sent you a friend request',
    'Posted a new photo',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return NotificationWidget(
          userName: names[index],
          action: actions[index % actions.length],
          description: '${index + 1} minutes ago',
        );
      },
    );
  }
}
