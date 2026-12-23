import '../entities/work_order.dart';
import '../entities/work_order_status.dart';

// Contract defining data operations for repair work order tickets.
abstract interface class WorkOrderRepository {
  // Returns all work orders, optionally filtered by [status].
  Future<List<WorkOrder>> getWorkOrders({WorkOrderStatus? status});

  // Returns a single work order matching [id], or `null` if not found.
  Future<WorkOrder?> getWorkOrderById(String id);

  // Persists a new [workOrder] record.
  Future<void> createWorkOrder(WorkOrder workOrder);

  // Updates an existing [workOrder] record.
  Future<void> updateWorkOrder(WorkOrder workOrder);

  // Deletes the work order matching [id].
  Future<void> deleteWorkOrder(String id);
}
