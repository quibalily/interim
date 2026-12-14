
import 'package:flutter_test/flutter_test.dart';
import 'package:mobprog_interim/main.dart';

void main() {
  testWidgets('IlysApp displays the signup page', (WidgetTester tester) async {
    await tester.pumpWidget(const IlysApp());

    expect(find.text('Create Account'), findsOneWidget);

  });
}
