import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:switch_demo/main.dart';

void main() {
  testWidgets('Switch toggles the status text', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Switch Widget'), findsOneWidget);
    expect(find.text('Notifications are ON'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(find.text('Notifications are OFF'), findsOneWidget);
  });
}
