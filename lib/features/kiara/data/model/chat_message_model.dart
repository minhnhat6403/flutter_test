import 'package:my_flutter_app/features/kiara/domain/entities/chat_message.dart';

class ChatMessageModel extends ChatMessage{
  ChatMessageModel({
    required super.text,
    required super.sender,
    required super.timestamp,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      text: json['text'],
      sender: json['sender'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}