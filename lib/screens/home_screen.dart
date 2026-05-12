import 'package:flutter/material.dart';

import '../../widgets/common_topbar.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, dynamic>> users = [
    {
      "name": "Mateen Abbas",
      "message": "Hello bro",
      "time": "10:20 PM",
      "image": "assets/user_male.png",
    },
    {
      "name": "Azan Abbas",
      "message": "How are you?",
      "time": "09:10 PM",
      "image": "assets/user.png",
    },
    {
      "name": "Mahnoor Abbas",
      "message": "Send me files",
      "time": "Yesterday",
      "image": "assets/user_female.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonTopBar(
        title: "Chats",

        onProfileTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProfileScreen(),
            ),
          );
        },
      ),

      body: Column(
        children: [
          /// SEARCH
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search chats...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          /// USERS LIST
          Expanded(
            child: ListView.builder(
              itemCount: users.length,

              itemBuilder: (context, index) {
                final user = users[index];

                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                          userName: user['name'],
                        ),
                      ),
                    );
                  },

                  leading: CircleAvatar(
                    radius: 26,
                    backgroundImage: AssetImage(
                      user['image'],
                    ),
                  ),

                  title: Text(
                    user['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(user['message']),

                  trailing: Text(
                    user['time'],
                    style: const TextStyle(fontSize: 12),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}