// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:plant_disease_detector/main.dart';
import 'package:plant_disease_detector/services/auth_service.dart';

void main() {
  testWidgets('App loads login page when not authenticated',
      (WidgetTester tester) async {
    final authService = AuthService();
    await tester.pumpWidget(MyApp(authService: authService));

    // Verify that the login page appears when not authenticated
    expect(find.text('Login'), findsWidgets);
  });
}
