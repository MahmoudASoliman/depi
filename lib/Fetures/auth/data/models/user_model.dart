class UserModel {
  final String uid;
  final String? email;
  final String? displayName;

  const UserModel({required this.uid, this.email, this.displayName});

  factory UserModel.fromFirebase(Map<String, dynamic> m) =>
      UserModel(uid: m['uid'] as String, email: m['email'] as String?, displayName: m['displayName'] as String?);
}
