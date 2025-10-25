class UserModel {
  final int? id;
  final String username;
  final String email;
  final String phone;
  final String password;
  final String profileImage;

  UserModel({
    this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
    required this.profileImage,
  });

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'email': email,
      'phone': phone,
      'password': password,
      'profileImage': profileImage,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      username: map['username'],
      email: map['email'],
      phone: map['phone'],
      password: map['password'],
      profileImage: map['profileImage'],
    );
  }
}
