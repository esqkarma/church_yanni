 class LanguageEvent {}

class ChangeLanguageEvent extends LanguageEvent{
  final String languageCode;
  ChangeLanguageEvent({required this.languageCode});
}
class CheckSavedLanguageEvent extends LanguageEvent{}
