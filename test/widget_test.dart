import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:ali_flutter_template/features/auth/presentation/screens/login_screen.dart';

void main() {
  Widget buildTestApp() {
    return const ProviderScope(child: MaterialApp(home: LoginScreen()));
  }

  testWidgets('login button disabled until fields are filled', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildTestApp());

    final loginButton = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(loginButton.onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'user@example.com');
    await tester.pump();

    final stillDisabled = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(stillDisabled.onPressed, isNull);

    await tester.enterText(find.byType(TextField).last, 'password123');
    await tester.pump();

    final enabledButton = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(enabledButton.onPressed, isNotNull);
  });

  testWidgets('shows success snackbar when login is tapped', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildTestApp());

    await tester.enterText(find.byType(TextField).first, 'user@example.com');
    await tester.enterText(find.byType(TextField).last, 'password123');
    await tester.pump();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Login success (fake)'), findsOneWidget);
  });

  testWidgets('shows error snackbar when login fails', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestApp());

    await tester.enterText(find.byType(TextField).first, 'invalid@example.com');
    await tester.enterText(find.byType(TextField).last, 'password123');
    await tester.pump();

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    expect(find.text('Email or password is incorrect.'), findsOneWidget);
  });
}
