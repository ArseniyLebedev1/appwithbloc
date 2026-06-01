import 'package:appwithbloc/src/app.dart';
import 'package:appwithbloc/src/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows seeded tasks and adds a new task', (tester) async {
    await tester.pumpWidget(
      TaskPlannerApp(dependencies: InjectionContainer.create()),
    );

    await tester.pumpAndSettle();

    expect(find.text('Task Planner'), findsOneWidget);
    expect(find.text('Выполнено 2 из 3'), findsOneWidget);
    expect(find.text('Добавить свою задачу и проверить UI'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Подготовить репозиторий');
    await tester.tap(find.text('Добавить'));
    await tester.pumpAndSettle();

    expect(find.text('Подготовить репозиторий'), findsOneWidget);
    expect(find.text('Выполнено 2 из 4'), findsOneWidget);
  });
}
