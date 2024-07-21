class SearchEvent{}

class LoadEmailsEvent extends SearchEvent{
late String text;
LoadEmailsEvent({required this.text});
}