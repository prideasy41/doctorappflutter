import 'package:eazydoctor/app_config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'local_data_source.dart';
import 'style.dart';

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit() : super(AppTheme.darkTheme);

  static String themeType = AppConfig.defaultTheme;
  static String lightTheme = 'light';
  static String darkTheme = 'dark';

  void selectTheme(ThemeData theme) {
    emit(theme);
  }

  void getCurrentTheme() async {
    themeType = await LocalDataSource().getCurrentTheme();
    ThemeData themeData = getTheme(themeType);
    selectTheme(themeData);
  }

  Future<void> setCurrentTheme(String theme) async {
    await LocalDataSource().setCurrentTheme(theme);
    themeType = theme;
    ThemeData themeData = getTheme(theme);
    selectTheme(themeData);
  }

  ThemeData getTheme(String theme) {
    return theme == lightTheme ? AppTheme.lightTheme : AppTheme.darkTheme;
  }
}
