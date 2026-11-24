import 'package:flutter/material.dart';
import '../constant.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF064E3B),
                  Color(0xFF047857),
                  Color(0xFF10B981),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.facebook,
              size: 70,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFF047857),
            child: Icon(
              Icons.person,
              size: 60,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            UserAccount.name,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF064E3B),
            ),
          ),
          Text(
            UserAccount.email,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          const Card(
            color: Colors.white,
            child: ListTile(
              leading: Icon(
                Icons.verified_user,
                color: Color(0xFF047857),
              ),
              title: Text('Account Status'),
              subtitle: Text('Active'),
            ),
          ),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.email,
                color: Color(0xFF047857),
              ),
              title: const Text('Email Address'),
              subtitle: Text(UserAccount.email),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}
