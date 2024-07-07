

import 'package:driver_taxi/auth_bloc/login_page/auth_state.dart';
import 'package:driver_taxi/bloc_widgets/widget_event.dart';
import 'package:driver_taxi/bloc_widgets/widget_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WidgetBloc extends Bloc<WidgetEvent, WidgetState>{
  WidgetBloc() : super (WidgetInitialState()){
    on<MessageChoseEvent>((event, emit) {
      emit(MessageChoseState());
    });
    on<WidgetInitialEvent>((event, emit){
      emit(WidgetInitialState());
    });

  }
}