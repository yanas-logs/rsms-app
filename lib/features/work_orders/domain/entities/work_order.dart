import 'work_order_status.dart';

// Core business entity representing a repair shop work order ticket.
class WorkOrder {
  final String id;
  final String ticketNumber; // e.g., WO-20210101-001
  final String customerName;
  final String customerPhone;

  // Device or asset details
  final String itemName; // e.g., "Device X Type"
  final String? itemIdentifier; // Optional: Serial Number, IMEI, or License Plate
  final String? includedAccessories; // e.g., "Accessories A, Accessories B" or "Accessories C"

  // Issue report and technician findings
  final String issueDescription;
  final String? technicianNotes;

  // Pricing and timestamps
  final double estimatedCost;
  final double finalCost;
  final WorkOrderStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? estimatedCompletion;

  const WorkOrder({
    required this.id,
    required this.ticketNumber,
    required this.customerName,
    required this.customerPhone,
    required this.itemName,
    this.itemIdentifier,
    this.includedAccessories,
    required this.issueDescription,
    this.technicianNotes,
    this.estimatedCost = 0.0,
    this.finalCost = 0.0,
    this.status = WorkOrderStatus.queued,
    required this.createdAt,
    this.updatedAt,
    this.estimatedCompletion,
  });

  // Creates a copy of this [WorkOrder] with the given fields replaced.
  WorkOrder copyWith({
    String? id,
    String? ticketNumber,
    String? customerName,
    String? customerPhone,
    String? itemName,
    String? itemIdentifier,
    String? includedAccessories,
    String? issueDescription,
    String? technicianNotes,
    double? estimatedCost,
    double? finalCost,
    WorkOrderStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? estimatedCompletion,
  }) {
    return WorkOrder(
      id: id ?? this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      itemName: itemName ?? this.itemName,
      itemIdentifier: itemIdentifier ?? this.itemIdentifier,
      includedAccessories: includedAccessories ?? this.includedAccessories,
      issueDescription: issueDescription ?? this.issueDescription,
      technicianNotes: technicianNotes ?? this.technicianNotes,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      finalCost: finalCost ?? this.finalCost,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      estimatedCompletion: estimatedCompletion ?? this.estimatedCompletion,
    );
  }
}
