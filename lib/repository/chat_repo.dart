import 'package:test_project/model/chat.dart';
import 'package:test_project/service/api_service.dart';
import 'package:dio/dio.dart';

class ChatRepository {
  final ApiService apiService;

  ChatRepository(this.apiService);

  Future<List<Message>> getMessagesByChatId(String chatId) async {
    try {
      final Response response = await apiService.get(
        "messages/get-messagesformobile/$chatId",
      );

      // If your API returns a List directly
      if (response.data is List) {
        return (response.data as List)
            .map<Message>((json) => Message.fromJson(json))
            .toList();
      }

      // If your API returns a Map with a 'data' field
      if (response.data is Map<String, dynamic> &&
          response.data['data'] is List) {
        final List<dynamic> data = response.data['data'];
        return data.map<Message>((json) => Message.fromJson(json)).toList();
      }

      throw Exception("Unexpected response format: ${response.data}");
    } catch (e) {
      rethrow;
    }
  }
}
