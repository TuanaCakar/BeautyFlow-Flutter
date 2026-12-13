import 'package:flutter_test/flutter_test.dart';
import 'package:beautyflow_mobile/main.dart';

void main() {
  testWidgets('BeautyFlow ana sayfa testi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const BeautyFlowApp());
    await tester.pumpAndSettle();

    expect(find.text('BeautyFlow'), findsOneWidget);
    expect(find.text('Popüler Ürünler'), findsOneWidget);
  });
}