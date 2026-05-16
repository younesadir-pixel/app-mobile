import 'package:flutter_test/flutter_test.dart';
import 'package:projet/main.dart';

void main() {
  testWidgets('Dashboard shows Projet title', (WidgetTester tester) async {
    await tester.pumpWidget(const ProjetApp());
    await tester.pumpAndSettle();

    expect(find.text('Projet'), findsOneWidget);
    expect(find.text('Écran connexion'), findsOneWidget);
  });
}
