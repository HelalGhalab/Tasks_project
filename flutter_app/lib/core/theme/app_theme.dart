import 'package:flutter/material.dart';
import 'package:tasks_debts_app/core/constants/app_colors.dart';
import 'package:tasks_debts_app/core/constants/app_constants.dart';

abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: AppConstants.fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.tasksBlue,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
    ),
  );
}
