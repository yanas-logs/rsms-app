import 'package:flutter_test/flutter_test.dart';
import 'package:rsm/features/work_orders/data/models/work_order_model.dart';
import 'package:rsm/features/work_orders/data/repositories/in_memory_work_order_repository.dart';
import 'package:rsm/features/work_orders/domain/entities/work_order_status.dart';
import 'package:rsm/features/work_orders/presentation/providers/work_order_provider.dart';

void main() {
  group('WorkOrderProvider', () {
    late InMemoryWorkOrderRepository repository;
    late WorkOrderProvider provider;

    setUp(() async {
      repository = InMemoryWorkOrderRepository([
        WorkOrderModel(
          id: '1',
          ticketNumber: 'WO-20261231-001',
          customerName: 'John Doe',
          customerPhone: '+15550100001',
          itemName: 'Item A',
          itemIdentifier: 'ID-A-001',
          includedAccessories: 'Accessories A',
          issueDescription: 'Sample issue description A.',
          estimatedCost: 350000,
          status: WorkOrderStatus.inProgress,
          createdAt: DateTime.utc(2026, 12, 31, 8, 0),
        ),
      ]);
      provider = WorkOrderProvider(repository: repository);
      await provider.loadWorkOrders();
    });

    test('adds a new ticket and filters by status', () async {
      await provider.addWorkOrder(
        customerName: 'Jane Doe',
        customerPhone: '+15550100002',
        itemName: 'Item B',
        includedAccessories: 'Accessories B',
        issueDescription: 'Sample issue description B.',
        estimatedCost: 500000,
      );

      expect(provider.allWorkOrders.length, 2);

      provider.setStatusFilter(WorkOrderStatus.queued);
      expect(provider.filteredWorkOrders.length, 1);
      expect(provider.filteredWorkOrders.first.itemName, 'Item B');
    });

    test('updates technician notes, final cost, and status', () async {
      await provider.updateWorkOrderDetails(
        id: '1',
        technicianNotes: 'Replaced part A.',
        finalCost: 425000,
        status: WorkOrderStatus.completed,
      );

      final updated = provider.findWorkOrderById('1');
      expect(updated, isNotNull);
      expect(updated!.technicianNotes, 'Replaced part A.');
      expect(updated.finalCost, 425000);
      expect(updated.status, WorkOrderStatus.completed);
    });

    test('deletes an existing work order by id', () async {
      await provider.deleteWorkOrder('1');

      expect(provider.allWorkOrders, isEmpty);
      expect(provider.findWorkOrderById('1'), isNull);
    });
  });
}
