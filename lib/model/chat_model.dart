class ChatModel {
  final String id;
  final bool isGroupChat;
  final List<Participant> participants;
  final LastMessage? lastMessage;

  ChatModel({
    required this.id,
    required this.isGroupChat,
    required this.participants,
    required this.lastMessage,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['_id'],
      isGroupChat: json['isGroupChat'],
      participants: (json['participants'] as List)
          .map((p) => Participant.fromJson(p))
          .toList(),
      lastMessage: json['lastMessage'] != null
          ? LastMessage.fromJson(json['lastMessage'])
          : null,
    );
  }
}

class Participant {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? profile;

  Participant({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.profile,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      profile: json['profile'],
    );
  }
}

class LastMessage {
  final String id;
  final String senderId;
  final String content;
  final String messageType;
  final String? fileUrl;
  final DateTime createdAt;

  LastMessage({
    required this.id,
    required this.senderId,
    required this.content,
    required this.messageType,
    this.fileUrl,
    required this.createdAt,
  });

  factory LastMessage.fromJson(Map<String, dynamic> json) {
    return LastMessage(
      id: json['_id'],
      senderId: json['senderId'],
      content: json['content'],
      messageType: json['messageType'],
      fileUrl: json['fileUrl'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
  Map<String, dynamic> toJson() => {
    '_id': id,
    'senderId': senderId,
    'content': content,
    'messageType': messageType,
    'fileUrl': fileUrl,
    'createdAt': createdAt.toIso8601String(),
  };
}
