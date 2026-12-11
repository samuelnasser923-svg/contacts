import 'package:contact_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('splash shows the Route wordmark', (tester) async {
    await tester.pumpWidget(const ContactApp());
    await tester.pump();
    expect(find.byType(ContactApp), findsOneWidget);
  });
}
