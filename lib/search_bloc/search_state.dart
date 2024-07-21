abstract class SearchState{}

class SearchInitialState extends SearchState{}

class EmailsLoadedState extends SearchState{
  late List emails;
  EmailsLoadedState({required this.emails});
}
class SearchErrorState extends SearchState{}