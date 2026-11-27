import 'package:flutter_test/flutter_test.dart';
import 'package:kavakeb/main.dart';

void main() {
  testWidgets('Kawakib app starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const KawakibApp());

    await tester.pump();

    expect(find.byType(KawakibApp), findsOneWidget);
  });
}