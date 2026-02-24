import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Messages',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.white
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note_rounded, color: AppTheme.purpleLight, size: 28),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          _buildActiveUsers(),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.bgCard.withOpacity(0.5),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              ), // FIXED: Changed ] to )
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 20),
                itemCount: sampleUsers.length,
                itemBuilder: (context, index) {
                  final user = sampleUsers[index];
                  // Mocking different message scenarios
                  String lastMsg = index % 2 == 0
                      ? "Sent a photo"
                      : "How are you doing today?";
                  String time = "${index + 2}m ago";
                  bool isUnread = index < 2;

                  return _buildChatTile(user, lastMsg, time, isUnread);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Horizontal Active Users List (Like Instagram Stories in Chat)
  Widget _buildActiveUsers() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: sampleUsers.length,
        itemBuilder: (context, index) {
          final user = sampleUsers[index];
          if (!user.isOnline) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Column(
              children: [
                AvatarWidget(url: user.avatarUrl, size: 60, isOnline: true),
                const SizedBox(height: 4),
                Text(
                  user.name.split(' ')[0],
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Individual Conversation Row
  Widget _buildChatTile(UserModel user, String message, String time, bool unread) {
    return ListTile(
      onTap: () {
        // This is where you would navigate to the detailed chat screen
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: AvatarWidget(url: user.avatarUrl, size: 55),
      title: Text(
        user.name,
        style: TextStyle(
          color: Colors.white,
          fontWeight: unread ? FontWeight.bold : FontWeight.normal,
          fontSize: 16,
        ),
      ),
      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: unread ? AppTheme.purpleLight : Colors.white38,
          fontSize: 14,
          fontWeight: unread ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(time, style: const TextStyle(color: Colors.white24, fontSize: 11)),
          const SizedBox(height: 4),
          if (unread)
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: AppTheme.purple,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}