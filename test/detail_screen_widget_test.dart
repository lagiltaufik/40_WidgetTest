import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:urok40/detail_screen.dart';
import 'package:urok40/main.dart';

void main() {
  testWidgets("DetailScreen test", (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    await tester.enterText(find.byKey(const ValueKey("TaskTitle")), "text1");
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text("text1"), findsOneWidget);
    await tester.tap(find.text("text1"));
    await tester.pumpAndSettle();
    expect(find.text("text1"), findsOneWidget);
    expect(find.byType(DetailScreen), findsOneWidget);
  });
}
