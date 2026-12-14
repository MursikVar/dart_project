class User {
  final String? firstName;
  final String? lastName;
  final String? website;

  User(this.firstName, this.lastName, this.website);

  User.fromFson(Map<String, dynamic> json) 
    : this.firstName = json['first_name'],
      this.lastName = json['last_name'],
      this.website = json['website'];
}

class UserList{
  final List<User> users;

  UserList(this.users);

  UserList.fromFson(List<dynamic> userJson) : users = userJson.map((user) =>  User.fromFson(user)).toList();
}