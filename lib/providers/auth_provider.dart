import 'package:ecommerce_final/models/auth_model.dart';
import 'package:ecommerce_final/services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;

  Future<bool> signup({
    required String phone,
    required String password,
    required String email,
    required String name,
  }) async {
    final response = await AuthService.signup(
      phone: phone,
      password: password,
      email: email,
      name: name,
    );
    auth = response;
    return response.status;
  }

  Future<bool> login({required String password, required String email}) async {
    final response = await AuthService.login(password: password, email: email);
    auth = response;
    return response.status;
  }
}
