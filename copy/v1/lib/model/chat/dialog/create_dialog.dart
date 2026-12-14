class CreateDialog {
  final String? name;
  final String type;
  final List<String> participants;

  CreateDialog({
     this.name,
    required this.participants,
    required this.type,
  });

  Map<String, dynamic> toJson() => {
    'type': type,
    'name': name,
    'participants': participants,
  };
}

class CreateDialogResponse {
  final int id;
  final String type;
  final DateTime? created_at;
  final int? unread_count;

  CreateDialogResponse({
    required this.id,
    this.created_at,
    this.unread_count,
    required this.type,
  });

  factory CreateDialogResponse.fromJson(Map<String, dynamic> json) {
    return CreateDialogResponse(
      id: json['id'],
      type: json['type'],
      unread_count: json['unread_count'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null, 
    );
  }
}
