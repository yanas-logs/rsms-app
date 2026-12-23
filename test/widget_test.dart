import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rsm/features/work_orders/data/repositories/in_memory_work_order_repository.dart';
import 'package:rsm/features/work_orders/presentation/providers/work_order_provider.dart';
import 'package:rsm/main.dart';

void main() {
  testWidgets('RSMS app renders dashboard title', (WidgetTester tester) async {
    final repository = InMemoryWorkOrderRepository();

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => WorkOrderProvider(repository: repository),
        child: const RsmsApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('RSMS Dashboard'), findsOneWidget);
  });
}
