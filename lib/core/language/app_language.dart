class AppLanguage {
  final String code;
  final String name;
  final String flagUrl;

  AppLanguage({required this.code, required this.name, required this.flagUrl});
}

final List<AppLanguage> appLanguages = [
  AppLanguage(
    code: "en",
    name: "English",
    flagUrl: "https://flagcdn.com/w40/us.png",
  ),
  AppLanguage(
    code: "fr",
    name: "Français",
    flagUrl: "https://flagcdn.com/w40/fr.png",
  ),
  AppLanguage(
    code: "es",
    name: "Español",
    flagUrl: "https://flagcdn.com/w40/es.png",
  ),
  AppLanguage(
    code: "pt",
    name: "Português",
    flagUrl: "https://flagcdn.com/w40/pt.png",
  ),
];
