import 'auth_service.dart';

class InstanceAuth {
  static final InstanceAuth _instance = InstanceAuth._internal();
  factory InstanceAuth() => _instance;
  InstanceAuth._internal();

  final AuthService authService = AuthService();
}
