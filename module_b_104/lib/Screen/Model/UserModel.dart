class UserModel {
  final int id;
  final String email;
  final String name;
  final String profileImage;

  UserModel({required this.id, required this.email, required this.name, required this.profileImage});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      profileImage: json['profileImage']
    );
  }
}

class LoginResponse {
  final bool success;
  final String message;
  final String token;

  LoginResponse(
      {required this.success, required this.message, required this.token});


  // fromJsone그냥 이름이다 관습인데 내가 마음대로 바꿔도 됨 => make User
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
        success: json['success'],
        message: json['message'],
        token: json['data']['token']
    );
  }
}
