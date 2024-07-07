

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState>{
  AuthBloc(): super (InitialState()){

    final authservice = AuthService();/// instance of AuthService

    on<LoginEvent>((event, emit) async {

      try{
        /// using method to retrieve data  about user
        await authservice.signInWithEmailAndPassword(
          event.email,
          event.password,
        );

      }
      ///catch errors
      catch(e){
        emit(ErrorState(errorMessage: e.toString()));
      }
    });
    on<SignUpEvent>((event,emit)async{
      //account created
      if (event.confrimPassword == event.password) {
        try {
          await authservice.signUPWithEmailAndPassword(
            event.email,
            event.password,
          );
        } catch (e) {
          emit(ErrorState(errorMessage: e.toString()));

        }
      }
      else{
        emit(ConfirmPasswordError());
      }
    });
  }

}