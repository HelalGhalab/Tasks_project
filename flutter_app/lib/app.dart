import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tasks_debts_app/core/constants/app_constants.dart';
import 'package:tasks_debts_app/core/theme/app_theme.dart';
import 'package:tasks_debts_app/screens/project_setup_screen.dart';

class TasksDebtsApp extends StatelessWidget {
  const TasksDebtsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light,
      home: const ProjectSetupScreen(),
    );
  }
}
