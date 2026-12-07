import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activity_list_app/main.dart';

void main() {
  testWidgets('renders activity list, filters by status, and opens detail sheet',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ActivityListApp());
    await tester.pumpAndSettle();

    expect(find.text('รายการกิจกรรม'), findsOneWidget);
    expect(find.text('Flutter UI/UX Design Workshop'), findsOneWidget);
    expect(find.text('กิจกรรมทั้งหมด (8 รายการ)'), findsOneWidget);

    final completedChip = find.descendant(
      of: find.byType(SingleChildScrollView),
      matching: find.text('เสร็จสิ้น'),
    );
    await tester.ensureVisible(completedChip);
    await tester.tap(completedChip);
    await tester.pumpAndSettle();

    expect(find.text('เสร็จสิ้น (2 รายการ)'), findsOneWidget);
    expect(find.text('ค่ายพัฒนาทักษะผู้นำนักศึกษา'), findsOneWidget);
    expect(find.text('Flutter UI/UX Design Workshop'), findsNothing);

    await tester.tap(find.text('ค่ายพัฒนาทักษะผู้นำนักศึกษา'));
    await tester.pumpAndSettle();

    expect(find.text('รายละเอียดกิจกรรม'), findsOneWidget);
    expect(find.text('กิจกรรมเสร็จสิ้นแล้ว'), findsOneWidget);
  });
}
