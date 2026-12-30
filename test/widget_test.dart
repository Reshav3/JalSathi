import 'package:flutter_test/flutter_test.dart';
import 'package:jal_sathi/app.dart';

void main() {
  testWidgets('Splash page shows app name and button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const JalSathiApp());

    expect(find.text('JalSathi'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
