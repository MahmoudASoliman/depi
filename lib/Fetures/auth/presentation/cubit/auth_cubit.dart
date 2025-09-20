import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_state.dart';
import 'package:depi/Fetures/auth/data/repo/user_repo.dart';
import 'package:depi/Fetures/auth/data/models/user_model.dart';

class AuthCubit extends Cubit<AuthState> {
  final UserRepo _repo;
  AuthCubit(this._repo) : super(const AuthInitial());

  Future<void> register(String username, String password) async {
    emit(const AuthLoading());
    try {
      await _repo.register(UserModel(username: username, password: password));
      emit(const RegisterSuccess());
    } catch (_) {
      emit(const AuthFailure('registration failed'));
    }
  }

  Future<void> login(String username, String password) async {
    emit(const AuthLoading());
    final user = await _repo.login(username, password);
    if (user == null) {
      emit(const AuthFailure('you are not found'));
    } else {
      emit(AuthSuccess(user));
    }
  }
}
