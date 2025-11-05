import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_project/features/chat/chat_screen.dart';
import 'package:test_project/features/home/home_viewmodel.dart';
import 'package:test_project/service/service_locator.dart'; // if you’re using get_it for DI

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<ChatListViewModel>()..fetchChats(),
      child: Consumer<ChatListViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.deepPurple,
              title: const Text('Home', style: TextStyle(color: Colors.white)),
              centerTitle: true,
            ),
            body: viewModel.isLoading
                ? const Center(child: CircularProgressIndicator())
                : viewModel.chats.isEmpty
                ? const Center(child: Text('No chats available'))
                : ListView.builder(
                    itemCount: viewModel.chats.length,
                    itemBuilder: (context, index) {
                      final chat = viewModel.chats[index];

                      // Get the logged-in user ID
                      final currentUserId = viewModel.currentUserId;

                      // Get the other participant
                      final otherUser = chat.participants.firstWhere(
                        (user) => user.id != currentUserId,
                        orElse: () => chat.participants.first,
                      );

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: const Color.fromARGB(
                            255,
                            168,
                            140,
                            247,
                          ),
                          backgroundImage:
                              (otherUser.profile != null &&
                                  otherUser.profile!.isNotEmpty)
                              ? NetworkImage('${otherUser.profile}')
                              : null,
                          child:
                              (otherUser.profile == null ||
                                  otherUser.profile!.isEmpty)
                              ? Text(
                                  otherUser.name.isNotEmpty
                                      ? otherUser.name[0].toUpperCase()
                                      : '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                        ),
                        title: Text(
                          otherUser.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          chat.lastMessage?.content ?? 'No messages yet',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: Text(
                          _formatTime(chat.lastMessage?.createdAt),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        onTap: () {
                          print("Tapped chatId: ${chat.id}");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChatDetailScreen(chatId: chat.id),
                            ),
                          );
                        },
                      );
                    },
                  ),
          );
        },
      ),
    );
  }

  /// Format message timestamp (e.g. "10:25 AM" or "03/11/2025")
  String _formatTime(DateTime? time) {
    if (time == null) return '';
    final now = DateTime.now();
    if (now.difference(time).inDays == 0) {
      return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
    } else {
      return "${time.day}/${time.month}/${time.year}";
    }
  }
}
