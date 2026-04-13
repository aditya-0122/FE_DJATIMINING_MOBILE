import 'package:flutter_test/flutter_test.dart';
import 'package:operator_djati_mining/main.dart'; 

void main() {
  testWidgets('Fix Test Error', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp()); // Memanggil MyApp sesuai main.dart
    expect(find.text('DJATI MINING'), findsOneWidget);
  });
}