import '../../domain/entities/work_order_status.dart';
import '../models/work_order_model.dart';

// Provides sample work order records for local development and UI preview.
List<WorkOrderModel> buildInitialWorkOrderSeeds() {
  final now = DateTime.now();

  return [
    WorkOrderModel(
      id: '1',
      ticketNumber: 'WO-20261229-001',
      customerName: 'John Doe',
      customerPhone: '+15550100001',
      itemName: 'Item A',
      itemIdentifier: 'ID-A-001',
      includedAccessories: 'Accessories A, Accessories B',
      issueDescription: 'Sample issue description A.',
      estimatedCost: 350000,
      status: WorkOrderStatus.inProgress,
      createdAt: now.subtract(const Duration(hours: 4)),
    ),
    WorkOrderModel(
      id: '2',
      ticketNumber: 'WO-20261229-002',
      customerName: 'Jane Doe',
      customerPhone: '+15550100002',
      itemName: 'Item B',
      itemIdentifier: 'ID-B-002',
      includedAccessories: 'Accessories C',
      issueDescription: 'Sample issue description B.',
      estimatedCost: 1200000,
      status: WorkOrderStatus.queued,
      createdAt: now.subtract(const Duration(hours: 1)),
    ),
  ];
}
