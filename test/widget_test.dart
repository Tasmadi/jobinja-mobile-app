import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const JobinjaApp());

    expect(find.text('برای مشاهده فرصت‌های شغلی وارد حساب خود شوید'), findsOneWidget);
  });
}
