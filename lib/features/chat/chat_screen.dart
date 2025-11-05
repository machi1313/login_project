import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_project/features/chat/chat_viewmodel.dart';
import 'package:test_project/service/service_locator.dart';

class ChatDetailScreen extends StatelessWidget {
  final String chatId;

  const ChatDetailScreen({super.key, required this.chatId});

  @override
  Widget build(BuildContext context) {
    final vm = getIt<ChatDetailViewModel>(param1: chatId)..fetchMessages();

    return ChangeNotifierProvider<ChatDetailViewModel>.value(
      value: vm,
      child: Consumer<ChatDetailViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Chat'),
              backgroundColor: Colors.deepPurple,
            ),
            body: viewModel.isLoading
                ? const Center(child: CircularProgressIndicator())
                : viewModel.messages.isEmpty
                ? const Center(child: Text('No messages'))
                : ListView.builder(
                    itemCount: viewModel.messages.length,
                    itemBuilder: (context, index) {
                      final message = viewModel.messages[index];

                      final isMe =
                          message.senderId !=
                          viewModel.chatId; 

                      debugPrint(
                        "Message senderId: ${message.senderId}, chatId: ${message.chatId}, isMe: $isMe",
                      );

                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isMe ? Colors.deepPurple : Colors.grey[300],
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(12),
                              topRight: const Radius.circular(12),
                              bottomLeft: isMe
                                  ? const Radius.circular(12)
                                  : const Radius.circular(0),
                              bottomRight: isMe
                                  ? const Radius.circular(0)
                                  : const Radius.circular(12),
                            ),
                          ),
                          child: message.messageType == 'text'
                              ? Text(
                                  message.content,
                                  style: TextStyle(
                                    color: isMe ? Colors.white : Colors.black,
                                  ),
                                )
                              : message.messageType == 'file'
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (message.fileName != null)
                                      Text(
                                        message.fileName!,
                                        style: TextStyle(
                                          color: isMe
                                              ? Colors.white
                                              : Colors.black,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    const SizedBox(height: 5),
                                    if (message.fileUrl != null)
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          message.fileUrl!,
                                          width: 200,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                  ],
                                )
                              : const SizedBox.shrink(),
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
