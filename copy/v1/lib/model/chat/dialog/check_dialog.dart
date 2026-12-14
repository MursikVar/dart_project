class CheckDialog {
  final int id;
  final String type;
  final DateTime? created_at;
  final int? unread_count;

  CheckDialog({
    required this.id,
    this.created_at,
    this.unread_count,
    required this.type,
  });

  factory CheckDialog.fromJson(Map<String, dynamic> json) {
    return CheckDialog(
      id: json['id'],
      type: json['type'],
      created_at: DateTime.parse(json['created_at']),
      unread_count: json['unread_count'],
    );
  }
}