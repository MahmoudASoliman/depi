import 'package:depi/Fetures/auth/data/models/user_model.dart';
import 'package:depi/Fetures/auth/data/datasources/local_user_db.dart';

abstract class UserRepo {
  Future<void> register(UserModel user);
  Future<UserModel?> login(String username, String password);
}

class UserRepoImpl implements UserRepo {
  final LocalUserDb _db;
  UserRepoImpl(this._db);

  @override
  Future<void> register(UserModel user) async {
    await _db.registerUser(user);
  }

  @override
  Future<UserModel?> login(String username, String password) async {
    return _db.getUserByCreds(username, password);
  }
}
