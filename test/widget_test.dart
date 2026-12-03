import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_zoople/main.dart';

void main() {
  testWidgets('BMW Showroom displays Coupes, M Competition, and real images', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BmwShowroomApp());
    await tester.pumpAndSettle();

    expect(find.text('BMW Coupes & M Competition'), findsOneWidget);
    expect(find.text('Customize'), findsNothing);
    expect(find.byType(Image), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('BMW 230i Coupe'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('BMW 230i Coupe'), findsOneWidget);
    expect(find.text('Details'), findsWidgets);

    // Filter to M Competition
    await tester.scrollUntilVisible(
      find.text('M Competition (4)'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('M Competition (4)'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('BMW M2 Coupe'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('BMW M2 Coupe'), findsOneWidget);
    expect(find.text('BMW 230i Coupe'), findsNothing);
  });
}
