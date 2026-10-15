// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:sipa_mobile/main.dart';

void main() {
  testWidgets('SiPA Mobile Smoke Test', (WidgetTester tester) async {
    // Build aplikasi SiPA Mobile dan picu satu frame.
    await tester.pumpWidget(const SiPAMobileApp());

    // Memastikan teks judul 'SiPA Mobile' dan deskripsi muncul di WelcomePage
    expect(find.text('SiPA Mobile'), findsOneWidget);
    expect(find.text('Mulai Belajar'), findsOneWidget);
  });
}