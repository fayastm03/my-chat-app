import 'dart:convert';

import 'package:chat_app/core/config.dart';
import 'package:chat_app/features/auth/data/models/users_model.dart';
import 'package:http/http.dart' as http;

class AuthRemoteDataSource {
  // Use the configuration file for the base URL
  final String baseUrl = AppConfig.authEndpoint;

  Future<UserModel> login(
      {required String email, required String password}) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    return UserModel.fromJson(jsonDecode(response.body)['user']);
  }

  Future<UserModel> register(
      {required String username,
      required String email,
      required String password}) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
          {'username': username, 'email': email, 'password': password}),
    );

    print(response.body);

    return UserModel.fromJson(jsonDecode(response.body)['user']);
  }
}
