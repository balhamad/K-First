import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:discover_k_ver_1/presentation/screens/sign_in_screen.dart';

void main() {
  testWidgets('sign-in form requires an email', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignInScreen()));

    expect(find.text('Email is required'), findsNothing);
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();

    expect(find.text('Email is required'), findsOneWidget);
  });
}
