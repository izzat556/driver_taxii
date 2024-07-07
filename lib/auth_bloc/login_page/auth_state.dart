abstract class AuthState{}

class InitialState extends AuthState{}

class LoginState extends AuthState{}

class ErrorState extends AuthState{
  late String errorMessage;
  ErrorState({required this.errorMessage});
}
class SignInState extends AuthState{}

class ConfirmPasswordError extends AuthState{}///rakhimamadreymovasunshine