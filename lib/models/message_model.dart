/// Message model - for chat with guide
library;

enum MessageSender { user, guide }

class MessageModel {
  final String id;
  final String content;
  final MessageSender sender;
  final DateTime timestamp;

  const MessageModel({
    required this.id,
    required this.content,
    required this.sender,
    required this.timestamp,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      content: json['content'] as String,
      sender: json['sender'] == 'guide'
          ? MessageSender.guide
          : MessageSender.user,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'content': content,
        'sender': sender == MessageSender.guide ? 'guide' : 'user',
        'timestamp': timestamp.toIso8601String(),
      };
}
