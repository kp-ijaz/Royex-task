class UserModel {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phoneNumber;
  final String? phoneCode;
  final String? password;
  final String? memberFirebaseToken;
  final bool? rememberMe;
  final String? firebaseToken;

  UserModel({
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.phoneCode,
    this.password,
    this.memberFirebaseToken,
    this.rememberMe,
    this.firebaseToken,
  });

  Map<String, dynamic> toRegisterJson() => {
    "firstName": firstName ?? "",
    "lastName": lastName ?? "",
    "email": email ?? "",
    "phoneNumber": phoneNumber ?? "",
    "phoneCode": phoneCode ?? "",
    "password": password ?? "",
    "retypedPassword": password ?? "",
    "memberFirebaseToken": memberFirebaseToken ?? "",
  };

  Map<String, dynamic> toLoginJson() => {
    "email": email ?? "",
    "password": password ?? "",
    "firebaseToken": firebaseToken ?? "",
    "rememberMe": rememberMe ?? true,
  };
}
