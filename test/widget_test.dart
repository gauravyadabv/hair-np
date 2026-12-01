import 'package:flutter_test/flutter_test.dart';
import 'package:traya_hair_test/main.dart';

void main() {
  testWidgets('TrayaApp renders HomeScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const TrayaApp());
    expect(find.text('Traya.'), findsOneWidget);
    expect(find.text('TAKE THE HAIR TEST™'), findsWidgets);
  });
}
