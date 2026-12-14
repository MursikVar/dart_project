//Модель, которая хранит информацию только об одном посте

class Post {
  final String id;
  final String title;
  final String body;

  Post({
    required this.id,
    required this.title,
    required this.body,
  });

  factory Post.fromJson( Map<String, dynamic> json ){
    return Post(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'id': id,
      'title': title,
      'body': body,
    };
  }
}
