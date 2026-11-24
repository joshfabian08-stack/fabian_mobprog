import 'package:flutter/material.dart';
import '../constant.dart';

class NotificationWidget extends StatelessWidget {
  final String userName;
  final String action;
  final String description;

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.action,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),

        leading: const CircleAvatar(
          radius: 23,
          backgroundColor: fbPrimary,
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),

        // Username - Pure black
        title: Text(
          userName,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),

            // Notification message - Pure black
            Text(
              action,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 4),

            // Timestamp - Dark gray
            Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF424242),
              ),
            ),
          ],
        ),

        trailing: const Icon(
          Icons.more_horiz,
          color: fbPrimary,
          size: 24,
        ),
      ),
    );
  }
}
