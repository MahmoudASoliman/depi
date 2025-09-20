import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:depi/Fetures/auth/data/models/user_model.dart';

abstract class UserRepo {
  Future<UserModel?> registerEmail(String email, String password);
  Future<UserModel?> loginEmail(String email, String password);
  Future<UserModel?> signInWithGoogle();
  Future<void> logout();
  UserModel? currentUser();
}

class UserRepoFirebase implements UserRepo {
  final FirebaseAuth _fa;
  final GoogleSignIn _gsi;

  UserRepoFirebase({FirebaseAuth? auth, GoogleSignIn? google})
    : _fa = auth ?? FirebaseAuth.instance,
      // fix: النسخة الجديدة من google_sign_in تحتاج named constructor
      _gsi = google ?? GoogleSignIn.standard();

  UserModel? _toModel(User? u) {
    if (u == null) return null;
    return UserModel(uid: u.uid, email: u.email, displayName: u.displayName);
  }

  @override
  UserModel? currentUser() => _toModel(_fa.currentUser);

  @override
  Future<UserModel?> registerEmail(String email, String password) async {
    final cred = await _fa.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _toModel(cred.user);
  }

  @override
  Future<UserModel?> loginEmail(String email, String password) async {
    final cred = await _fa.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _toModel(cred.user);
  }

  @override
  Future<UserModel?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _gsi.signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCred = await _fa.signInWithCredential(credential);
    return _toModel(userCred.user);
  }

  @override
  Future<void> logout() async {
    try {
      await _gsi.signOut();
    } finally {
      await _fa.signOut();
    }
  }
}
