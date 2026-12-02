
class UsersModel {
  List<UserModel>? users;
  int? total;
  int? skip;
  int? limit;
 
  UsersModel({
    this.users,
    this.total,
    this.skip,
    this.limit,
  });

  factory UsersModel.fromJson(Map<String, dynamic> json) {
    return UsersModel(
      users: (json['users'] as List?)
          ?.map((item) => UserModel.fromJson(item))
          .toList(),
      total: json['total'],
      skip: json['skip'],
      limit: json['limit'],
    );
  }
}

class UserModel {
  int? id;
  String? firstName;
  String? lastName;
  int? age;
  String? gender;
  String? email;
  String? phone;
  String? username;
  String? image;

  UserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.age,
    this.gender,
    this.email,
    this.phone,
    this.username,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      age: json['age'],
      gender: json['gender'],
      email: json['email'],
      phone: json['phone'],
      username: json['username'],
      image: json['image'],
    );
  }
}
