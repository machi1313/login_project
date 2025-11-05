import 'package:flutter/material.dart';
import 'package:test_project/model/chat.dart';
import 'package:test_project/repository/chat_repo.dart';

class ChatDetailViewModel extends ChangeNotifier {
  final ChatRepository repository;
  final String chatId;
  ChatDetailViewModel(this.repository, this.chatId);

  bool isLoading = false;
  List<Message> messages = [];

  Future<void> fetchMessages() async {
    isLoading = true;
    notifyListeners();
    debugPrint(" Fetching messages for chatId: $chatId");

    try {
      final result = await repository.getMessagesByChatId(chatId);
      debugPrint("✅ Received messages: ${result.length}");
      messages = result;
    } catch (e, st) {
      debugPrint(" Error fetching messages: $e\n$st");
    } finally {
      isLoading = false;
      debugPrint(" Loading complete");
      notifyListeners();
    }
  }
}
