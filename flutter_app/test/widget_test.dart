import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasks_debts_app/app.dart';
import 'package:tasks_debts_app/core/constants/app_constants.dart';

void main() {
  testWidgets(
    'يعرض التطبيق نقطة البداية العربية باتجاه RTL',
    (WidgetTester tester) async {
      await tester.pumpWidget(const TasksDebtsApp());
      await tester.pumpAndSettle();

      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text('المرحلة الأولى: إعداد المشروع'), findsOneWidget);

      final directions = tester.widgetList<Directionality>(
        find.byType(Directionality),
      );
      expect(
        directions.any(
          (direction) => direction.textDirection == TextDirection.rtl,
        ),
        isTrue,
      );
    },
  );
}
