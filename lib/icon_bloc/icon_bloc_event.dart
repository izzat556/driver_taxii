part of 'icon_bloc_bloc.dart';

abstract class IconBlocEvent {}

class IconInitialEvent extends IconBlocEvent{
late bool isEmpty;
 IconInitialEvent ({required this.isEmpty});
}

class IconChangedEvent extends IconBlocEvent{
  late bool isNotEmpty;
  IconChangedEvent({required this.isNotEmpty});
}