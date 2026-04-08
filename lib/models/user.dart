class User {
  String sub;
  String username;
  String email;
  String firstName;
  String lastName;
  String? mobile;
  String? id;
  int? usrDdn;
  int iat;
  int exp;

  User({
    required this.sub,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.mobile,
    required this.usrDdn,
    required this.iat,
    required this.id,
    required this.exp,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      sub: json['sub'],
      username: json['username'] ?? '',
      email: json['usrEmail'] ?? '',
      firstName: json['usrFirstName'] ?? '',
      mobile: json['usrMobile'] ?? '',
      lastName: json['usrLastName'] ?? '',
      usrDdn: json['usrDdn'] ?? 0,
      iat: json['iat'],
      exp: json['exp'],
      id: json['usrId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sub': sub,
      'username': username,
      'usrEmail': email,
      'firstName': firstName,
      'lastName': lastName,
      'usrMobile': mobile,
      'usrDdn': usrDdn,
      'iat': iat,
      'exp': exp,
      'usrId': id,
    };
  }

  static List<User> getUsersFromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => User.fromJson(json)).toList();
  }

  void printUserData() {
    print('sub: $sub');
    print('username: $username');
    print('email: $email');
    print('firstName: $firstName');
    print('lastName: $lastName');
    print('usrMobile: $mobile');
    print('usrDdn: $usrDdn');
    print('iat: $iat');
    print('id: $id');
    print('exp: $exp');
  }
}
