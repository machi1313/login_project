import 'package:test_project/model/chat_model.dart';
import 'package:test_project/service/api_service.dart';

class HomeChatRepo {
  final ApiService _apiService;
  HomeChatRepo(this._apiService);
  Future<List<ChatModel>> fetchChatList(String userId) async {
    final response = await _apiService.get("chats/user-chats/$userId");

    if (response.statusCode == 200) {
      final data = response.data as List;

      return data.map((chat) {
        return ChatModel.fromJson(chat);
      }).toList();
    } else {
      throw Exception('Failed to load chats: ${response.statusCode}');
    }
  }
}
