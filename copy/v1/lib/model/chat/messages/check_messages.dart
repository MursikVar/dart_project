class CheckMessages {
  final int id;
  final String sender_login;
  final String content;
  final DateTime sent_at;
  final bool? is_encrypted;

  CheckMessages({
    required this.id,
    required this.content,
    required this.sender_login,
    required this.sent_at,
    this.is_encrypted,
  });

  factory CheckMessages.fromJson(Map<String, dynamic> json) {
    return CheckMessages(
      id: json['id'],
      content: json['content'],
      sender_login: json['sender_login'],
      sent_at: DateTime.parse( json['sent_at']),
      is_encrypted: json['is_encrypted']
    );
  }
}
