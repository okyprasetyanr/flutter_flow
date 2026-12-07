class LoginEvent {}

class LoginEventLogin extends LoginEvent {
  final String userName;
  final String password;

  LoginEventLogin({required this.userName, required this.password});
}

class LoginEventAutoLogin extends LoginEvent {}

class LoginEventCreateAccount extends LoginEvent {}

class LoginEventForgotPassword extends LoginEvent {}
