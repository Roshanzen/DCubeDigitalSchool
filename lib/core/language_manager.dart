class LanguageManager {
  static final LanguageManager _instance = LanguageManager._internal();
  factory LanguageManager() => _instance;
  LanguageManager._internal();

  String _currentLanguage = 'en';

  String get currentLanguage => _currentLanguage;

  void setLanguage(String languageCode) {
    _currentLanguage = languageCode;
  }

  Map<String, dynamic> getTranslations() {
    switch (_currentLanguage) {
      case 'en':
        return {
          'app_title': 'EduManage Pro',
          'login': 'Login',
          'username': 'Username',
          'password': 'Password',

          'welcome': 'Welcome to EduManage Pro',
          'smart_learning': 'Smart Learning',
          'learning_subtitle': 'Integrated learning management tools',
          'community': 'Community',
          'community_subtitle': 'Connect students, teachers & parents',
          'academic_excellence': 'Academic Excellence',
          'academic_subtitle': 'Track and improve student performance',
        };
      case 'es':
        return {
          'app_title': 'EduManage Pro',
          'login': 'Iniciar Sesión',
          'username': 'Usuario',
          'password': 'Contraseña',

        };
      default:
        return {
          'app_title': 'EduManage Pro',
          'login': 'Login',
          'username': 'Username',
          'password': 'Password',

        };
    }
  }

  String getString(String key) {
    return getTranslations()[key] ?? key;
  }
}