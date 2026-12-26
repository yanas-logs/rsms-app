import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/work_order.dart';
import '../../domain/entities/work_order_status.dart';
import '../../domain/repositories/work_order_repository.dart';

// Modular state management for repair work orders backed by [WorkOrderRepository].
class WorkOrderProvider extends ChangeNotifier {
  final WorkOrderRepository _repository;

  WorkOrderProvider({required this._repository}) {
    loadWorkOrders();
  }

  List<WorkOrder> _workOrders = [];
  WorkOrderStatus? _selectedStatusFilter;
  bool _isLoading = false;

  bool get isLoading => _isLoading;
  WorkOrderStatus? get selectedStatusFilter => _selectedStatusFilter;

  // Returns all work orders sorted by creation date (newest first).
  List<WorkOrder> get allWorkOrders {
    final sorted = List<WorkOrder>.from(_workOrders)
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  // Returns work orders filtered by [_selectedStatusFilter], if set.
  List<WorkOrder> get filteredWorkOrders {
    if (_selectedStatusFilter == null) return allWorkOrders;
    return allWorkOrders
    .where((order) => order.status == _selectedStatusFilter)
    .toList();
  }

  // Loads all work orders from the injected repository.
  Future<void> loadWorkOrders() async {
    _isLoading = true;
    notifyListeners();

    _workOrders = await _repository.getWorkOrders();

    _isLoading = false;
    notifyListeners();
  }

  // Counts work orders matching the given [status].
  int countByStatus(WorkOrderStatus status) {
    return _workOrders.where((order) => order.status == status).length;
  }

  // Updates the active status filter for the list view.
  void setStatusFilter(WorkOrderStatus? status) {
    _selectedStatusFilter = status;
    notifyListeners();
  }

  // Generates a sequential ticket number formatted as WO-YYYYMMDD-XXX.
  String generateNextTicketNumber() {
    final datePart = DateFormat('yyyyMMdd').format(DateTime.now());
    final sequence = (_workOrders.length + 1).toString().padLeft(3, '0');
    return 'WO-$datePart-$sequence';
  }

  // Creates and stores a new [WorkOrder] through the repository.
  Future<void> addWorkOrder({
    required String customerName,
    required String customerPhone,
    required String itemName,
    String? itemIdentifier,
    String? includedAccessories,
    required String issueDescription,
    double estimatedCost = 0.0,
  }) async {
    final now = DateTime.now();
    final trimmedIdentifier = itemIdentifier?.trim();
    final trimmedAccessories = includedAccessories?.trim();

    final newOrder = WorkOrder(
      id: now.millisecondsSinceEpoch.toString(),
      ticketNumber: generateNextTicketNumber(),
      customerName: customerName.trim(),
      customerPhone: customerPhone.trim(),
      itemName: itemName.trim(),
      itemIdentifier: trimmedIdentifier == null || trimmedIdentifier.isEmpty
      ? null
      : trimmedIdentifier,
      includedAccessories:
      trimmedAccessories == null || trimmedAccessories.isEmpty
      ? null
      : trimmedAccessories,
      issueDescription: issueDescription.trim(),
      estimatedCost: estimatedCost,
      status: WorkOrderStatus.queued,
      createdAt: now,
    );

    await _repository.createWorkOrder(newOrder);
    await loadWorkOrders();
  }

  // Updates the lifecycle status of an existing work order by [id].
  Future<void> updateWorkOrderStatus(
    String id,
    WorkOrderStatus newStatus,
  ) async {
    final existing = await _repository.getWorkOrderById(id);
    if (existing == null) return;

    final updated = existing.copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
    );

    await _repository.updateWorkOrder(updated);
    await loadWorkOrders();
  }

  // Returns the cached work order matching [id], or `null` if missing.
  WorkOrder? findWorkOrderById(String id) {
    for (final order in _workOrders) {
      if (order.id == id) {
        return order;
      }
    }
    return null;
  }

  // Updates technician notes, final cost, and status for an existing ticket.
  Future<void> updateWorkOrderDetails({
    required String id,
    String? technicianNotes,
    required double finalCost,
    required WorkOrderStatus status,
  }) async {
    final existing = await _repository.getWorkOrderById(id);
    if (existing == null) return;

    final trimmedNotes = technicianNotes?.trim();
    final updated = existing.copyWith(
      technicianNotes:
      trimmedNotes == null || trimmedNotes.isEmpty ? null : trimmedNotes,
      finalCost: finalCost,
      status: status,
      updatedAt: DateTime.now(),
    );

    await _repository.updateWorkOrder(updated);
    await loadWorkOrders();
  }

  // Deletes a work order matching [id] through the repository.
  Future<void> deleteWorkOrder(String id) async {
    await _repository.deleteWorkOrder(id);
    await loadWorkOrders();
  }
}
