import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list/app.dart';

void main() {
  testWidgets('Todo page loads correctly', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Todo'), findsOneWidget);
  });
}
