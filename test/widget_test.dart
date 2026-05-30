import 'package:color_the_block/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App launches game screen', (tester) async {
    await tester.pumpWidget(const ColorTheBlockApp());
    expect(find.text('Color the Blocks'), findsOneWidget);
  });
}
