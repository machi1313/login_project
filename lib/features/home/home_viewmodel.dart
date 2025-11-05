import 'package:flutter/foundation.dart';
import 'package:test_project/model/chat_model.dart';
import 'package:test_project/repository/home_chat_repo.dart';
import 'package:test_project/service/secure_storage_service.dart';

class ChatListViewModel with ChangeNotifier {
  final HomeChatRepo _chatRepo;
  final SecureStorageService _secureStorageService;

  ChatListViewModel(this._chatRepo, this._secureStorageService);

  List<ChatModel> _chats = [];
  bool _isLoading = false;
  String? _currentUserId;

  List<ChatModel> get chats => _chats;
  bool get isLoading => _isLoading;
  String? get currentUserId => _currentUserId;

  Future<void> fetchChats() async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentUserId = await _secureStorageService.readKeyValue(
        SecureStorageKey.id,
      );

      debugPrint("🔐 Logged in user id: $_currentUserId");

      if (_currentUserId == null) {
        debugPrint('❌ No userId found in secure storage');
        _chats = []; // ensure list empty
        return; // ✅ will notify in finally block
      }

      debugPrint("📩 Fetching chats for user: $_currentUserId");
      _chats = await _chatRepo.fetchChatList(_currentUserId!);

      debugPrint("✅ Chats fetched: ${_chats.length}");
      for (var chat in _chats) {
        debugPrint("🗨️ Chat ID: ${chat.id}, Participants: ${chat.participants.length}, Last msg: ${chat.lastMessage?.content}");
      }

    } catch (e) {
      debugPrint('🔥 Error fetching chats: $e');
      _chats = [];
    } finally {
      _isLoading = false;
      notifyListeners();
      debugPrint("🔄 UI updated: loading=$_isLoading, chats=${_chats.length}");
    }
  }
}
