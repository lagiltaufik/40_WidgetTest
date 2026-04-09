import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:urok40/main.dart';

void main() {
  testWidgets("HomeScreen test", (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.byType(Text), findsNothing);

    for (int i = 0; i < 5; i++) {
      await tester.enterText(find.byKey(ValueKey("TaskTitle")), "Title text");
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pumpAndSettle(Duration(seconds: 1));

      expect(find.text("Success"), findsOneWidget);
      expect(find.byType(ListText), findsExactly(i + 1));
      expect(find.text("Error"), findsNothing);
    }

    await tester.enterText(find.byKey(ValueKey("TaskTitle")), "Title text");
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle(Duration(seconds: 1));

    expect(find.text("Success"), findsNothing);
    expect(find.byType(ListText), findsExactly(5));
    expect(find.text("Error"), findsOneWidget);
  });
}
