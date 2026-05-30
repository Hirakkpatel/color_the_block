import 'package:color_the_block/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Game screen shows title and puzzle grid', (tester) async {
    await tester.pumpWidget(const ColorTheBlockApp());

    expect(find.text('Color the Blocks'), findsOneWidget);
    expect(find.text('Match the numbered groups'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    expect(find.text('Hint (3)'), findsOneWidget);
    expect(find.text('Restart'), findsOneWidget);
  });
}
