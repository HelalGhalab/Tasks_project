import 'package:flutter/material.dart';
import 'package:tasks_debts_app/core/constants/app_colors.dart';
import 'package:tasks_debts_app/core/constants/app_constants.dart';

/// شاشة مؤقتة لاختبار تشغيل الهيكل الأساسي، وستستبدل في مرحلة الواجهات.
class ProjectSetupScreen extends StatelessWidget {
  const ProjectSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(
                Icons.check_circle_outline_rounded,
                color: AppColors.tasksBlue,
                size: 56,
              ),
              const SizedBox(height: 16),
              Text(
                'المرحلة الأولى: إعداد المشروع',
                textAlign: TextAlign.center,
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'تم تجهيز الهيكل الأساسي. ستُنفّذ قاعدة البيانات والواجهات والوظائف في مراحلها المحددة.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
