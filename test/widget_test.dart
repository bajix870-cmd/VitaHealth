import 'package:flutter_test/flutter_test.dart';
import 'package:vita_health/app/app.dart';

void main() {
  testWidgets('VitaHealth app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const VitaHealthApp());

    expect(find.text('VitaHealth'), findsWidgets);
  });
}
