import '../../domain/entities/work_order.dart';
import '../../domain/entities/work_order_status.dart';
import '../../domain/repositories/work_order_repository.dart';
import '../models/work_order_model.dart';

// In-memory implementation of [WorkOrderRepository] for initial UI integration.
class InMemoryWorkOrderRepository implements WorkOrderRepository {
  final List<WorkOrderModel> _records;

  InMemoryWorkOrderRepository([List<WorkOrderModel>? initialRecords])
  : _records = List<WorkOrderModel>.from(initialRecords ?? const []);

  @override
  Future<List<WorkOrder>> getWorkOrders({WorkOrderStatus? status}) async {
    final filtered = status == null
    ? _records
    : _records.where((item) => item.status == status);
    return List<WorkOrder>.unmodifiable(filtered);
  }

  @override
  Future<WorkOrder?> getWorkOrderById(String id) async {
    for (final record in _records) {
      if (record.id == id) {
        return record;
      }
    }
    return null;
  }

  @override
  Future<void> createWorkOrder(WorkOrder workOrder) async {
    _records.add(WorkOrderModel.fromEntity(workOrder));
  }

  @override
  Future<void> updateWorkOrder(WorkOrder workOrder) async {
    final index = _records.indexWhere((item) => item.id == workOrder.id);
    if (index == -1) {
      throw StateError('Work order not found: ${workOrder.id}');
    }
    _records[index] = WorkOrderModel.fromEntity(workOrder);
  }

  @override
  Future<void> deleteWorkOrder(String id) async {
    _records.removeWhere((item) => item.id == id);
  }
}
