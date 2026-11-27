import 'package:flutter_test/flutter_test.dart';
import 'package:pet_vibe/main.dart';

void main() {
  testWidgets('PetVibe renders root widget smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PetVibeApp());
    await tester.pumpAndSettle();

    expect(find.byType(PetVibeApp), findsOneWidget);
  });
}