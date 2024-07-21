part of 'icon_bloc_bloc.dart';


abstract class IconBlocState {}

class IconInitialState extends IconBlocState {
  late bool isEmpty;
  IconInitialState ({required this.isEmpty});
}

class IconChangedState extends IconBlocState{
  late bool isNotEmpty;
  IconChangedState({required this.isNotEmpty});
}
