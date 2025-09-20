import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_state.dart';
import 'package:depi/Fetures/auth/data/repo/user_repo.dart';

class AuthCubit extends Cubit<AuthState> {
  final UserRepo _repo;
  AuthCubit(this._repo) : super(const AuthInitial());

  Future<void> registerEmail(String email, String password) async {
    emit(const AuthLoading());
    try {
      final user = await _repo.registerEmail(email, password);
      if (user == null) {
        emit(const AuthFailure('registration failed'));
      } else {
        emit(const RegisterSuccess());
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> loginEmail(String email, String password) async {
    emit(const AuthLoading());
    try {
      final user = await _repo.loginEmail(email, password);
      if (user == null) {
        emit(const AuthFailure('you are not found'));
      } else {
        emit(AuthSuccess(user));
      }
    } catch (e) {
      emit(AuthFailure(_mapFirebaseError(e.toString())));
    }
  }

  Future<void> loginWithGoogle() async {
    emit(const AuthLoading());
    try {
      final user = await _repo.signInWithGoogle();
      if (user == null) {
        emit(const AuthFailure('operation cancelled'));
      } else {
        emit(AuthSuccess(user));
      }
    } catch (e) {
      emit(AuthFailure(_mapFirebaseError(e.toString())));
    }
  }

  String _mapFirebaseError(String raw) {
    if (raw.contains('user-not-found')) return 'you are not found';
    if (raw.contains('wrong-password')) return 'wrong password';
    if (raw.contains('email-already-in-use')) return 'email already in use';
    return raw;
  }
}
