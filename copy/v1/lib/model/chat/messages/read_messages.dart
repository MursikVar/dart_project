class ReadMessages {
  final int message_id;

  ReadMessages({required this.message_id});

  Map<String, dynamic> toJson() => {
    'message_id' : message_id
  };
}