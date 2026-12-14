class WriteMessages {
  final String content;
  final bool? is_encrypted;

  WriteMessages({required this.content, this.is_encrypted});

  Map<String, dynamic> toJson() => {
    'content': content,
    'is_encrypted': is_encrypted,
  };
}

class WriteMessagesResponse {
  final int id;
  final String sender_login;
  final String content;
  final DateTime? sent_at;
  final bool? is_encrypted;

  WriteMessagesResponse({
    required this.id,
    required this.sender_login,
    required this.content,
    this.sent_at,
    this.is_encrypted,
  });

  factory WriteMessagesResponse.fromJson(Map<String, dynamic> json) {
    return WriteMessagesResponse(
      id: json['id'],
      sender_login: json['sender_login'],
      content: json['content'],
      sent_at: json['sent_at'] != null ? DateTime.parse(json['sent_at']) : null,
      is_encrypted: json['is_encrypted'],
    );
  }
}
