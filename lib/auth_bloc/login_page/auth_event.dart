class AuthEvent{}

class LoginEvent extends AuthEvent{
  late String email;
  late String password;
  LoginEvent({required this.email, required this.password});
}

class SignUpEvent extends AuthEvent{
  late String email;
  late String password;
  late String confrimPassword;
  SignUpEvent({required this.email,required this.password,required this.confrimPassword});
}