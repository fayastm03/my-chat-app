import 'package:chat_app/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required String id,
    required String email,
    required String username,
    required String token,
  }) : super(id: id, email: email, username: username,token: token);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'],
      id: json['id'],
      username: json['username'],
      token: json['token'] ,
    );
  }
}
