import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('can add a task', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    // Starts empty
    expect(find.text('No tasks yet'), findsOneWidget);

    // Tap +, fill the title, save
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Buy milk');
    await tester.tap(find.text('Save Task'));
    await tester.pumpAndSettle();

    // Task now appears on the home screen
    expect(find.text('Buy milk'), findsOneWidget);
  });
}
