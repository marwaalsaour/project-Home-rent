import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';
import '../../widgets/main_app_bar.dart';
import 'chat_detail_screen.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8, // مؤقتًا
        itemBuilder: (context, index) {
          return _ChatTile(
            name: 'User ${index + 1}',
            message: 'Hey! Is the apartment still available?',
            time: '2:${index}0 PM',
            unread: index % 2 == 0,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ChatDetailScreen(userName: 'User ${index + 1}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final bool unread;
  final VoidCallback onTap;

  const _ChatTile({
    required this.name,
    required this.message,
    required this.time,
    required this.unread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: unread ? AppTheme.blue.withOpacity(0.1) : theme.cardColor,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: AppTheme.blue.withOpacity(0.2),
          child: const Icon(Icons.person, color: AppTheme.blue),
        ),
        title: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        subtitle: Text(message, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(time, style: TextStyle(color: theme.hintColor, fontSize: 12)),
            if (unread)
              const Icon(Icons.circle, color: AppTheme.blue, size: 10),
          ],
        ),
      ),
    );
  }
}
