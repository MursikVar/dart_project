class UpdateName {
  final String new_username;

  UpdateName({required this.new_username,});

  Map<String, dynamic> toJson() => {'new_username' : new_username};
}

class UpdateResponse{
  final String user_name;

  UpdateResponse({required this.user_name});

  factory UpdateResponse.fromJson(Map<String, dynamic> json){
    return UpdateResponse(user_name: json['user_name']);
  }
}