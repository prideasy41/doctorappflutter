import 'package:eazydoctor/app_config/theme_cubit.dart';

class AppConfig {
  static const String appName = 'EazyFarming';
  static const String packageName = 'com.flutter.flutter_farmer_user';
  static const String languageDefault = "en";
  static String defaultTheme = ThemeCubit.lightTheme;
  static const bool isDemoMode = true;
  static final Map<String, String> languagesSupported = {
    'en': "English",
    'ar': "عربى",
    'pt': "Portugal",
    'fr': "Français",
    'id': "Bahasa Indonesia",
    'es': "Español",
    'it': "italiano",
    'tr': "Türk",
    'sw': "Kiswahili",
    'ro': "Română",
    'de': "Deutsch",
  };
}
