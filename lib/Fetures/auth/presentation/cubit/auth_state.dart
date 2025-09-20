import 'package:depi/Fetures/auth/data/models/user_model.dart';

abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthSuccess extends AuthState {
  final UserModel user;
  const AuthSuccess(this.user);
}

class RegisterSuccess extends AuthState {
  const RegisterSuccess();
}

class AuthFailure extends AuthState {
  final String message;
  const AuthFailure(this.message);
}
