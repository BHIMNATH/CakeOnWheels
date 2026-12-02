import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:cake_on_wheels/main.dart';
import 'package:cake_on_wheels/providers/app_state_provider.dart';

void main() {
  testWidgets('CakeOnWheels app renders home screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppStateProvider(),
        child: const CakeOnWheelsApp(),
      ),
    );

    expect(find.text('Our Items'), findsOneWidget);
  });
}
