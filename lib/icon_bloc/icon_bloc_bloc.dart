import 'package:bloc/bloc.dart';
part 'icon_bloc_event.dart';
part 'icon_bloc_state.dart';

class IconBlocBloc extends Bloc<IconBlocEvent, IconBlocState> {
  IconBlocBloc() : super(IconInitialState(isEmpty: true)) {
    on<IconInitialEvent>((event, emit) {
      emit(IconInitialState(isEmpty: true));
    });
    on<IconChangedEvent>((event, emit) {
      emit(IconChangedState(isNotEmpty: false));
    });
  }
}
