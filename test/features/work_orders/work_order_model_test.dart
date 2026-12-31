import 'package:flutter_test/flutter_test.dart';
import 'package:rsm/features/work_orders/data/models/work_order_model.dart';
import 'package:rsm/features/work_orders/domain/entities/work_order.dart';
import 'package:rsm/features/work_orders/domain/entities/work_order_status.dart';

void main() {
  group('WorkOrderModel', () {
    final createdAt = DateTime.utc(2026, 12, 31, 10, 0);
    final updatedAt = DateTime.utc(2026, 12, 31, 12, 30);

    test('round-trips all fields through toMap and fromMap', () {
      final original = WorkOrderModel(
        id: '1',
        ticketNumber: 'WO-20261231-001',
        customerName: 'John Doe',
        customerPhone: '+15550100001',
        itemName: 'Item A',
        itemIdentifier: 'ID-A-001',
        includedAccessories: 'Accessories A, Accessories B',
        issueDescription: 'Sample issue description A.',
        technicianNotes: 'Sample diagnostic note A.',
        estimatedCost: 350000,
        finalCost: 400000,
        status: WorkOrderStatus.inProgress,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );

      final mapped = original.toMap();
      final restored = WorkOrderModel.fromMap(mapped);

      expect(restored.id, original.id);
      expect(restored.ticketNumber, original.ticketNumber);
      expect(restored.customerName, original.customerName);
      expect(restored.customerPhone, original.customerPhone);
      expect(restored.itemName, original.itemName);
      expect(restored.itemIdentifier, original.itemIdentifier);
      expect(restored.includedAccessories, original.includedAccessories);
      expect(restored.issueDescription, original.issueDescription);
      expect(restored.technicianNotes, original.technicianNotes);
      expect(restored.estimatedCost, original.estimatedCost);
      expect(restored.finalCost, original.finalCost);
      expect(restored.status, WorkOrderStatus.inProgress);
      expect(restored.createdAt, createdAt);
      expect(restored.updatedAt, updatedAt);
    });

    test('maps a domain WorkOrder entity via fromEntity', () {
      final entity = WorkOrder(
        id: '2',
        ticketNumber: 'WO-20261231-002',
        customerName: 'Jane Doe',
        customerPhone: '+15550100002',
        itemName: 'Item B',
        issueDescription: 'Sample issue description B.',
        createdAt: createdAt,
      );

      final model = WorkOrderModel.fromEntity(entity);

      expect(model.id, '2');
      expect(model.status, WorkOrderStatus.queued);
      expect(model.itemIdentifier, isNull);
      expect(model.technicianNotes, isNull);
    });
  });
}
