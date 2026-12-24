import '../../domain/entities/work_order.dart';
import '../../domain/entities/work_order_status.dart';

// Data transfer model for [WorkOrder] supporting map/JSON serialization.
class WorkOrderModel extends WorkOrder {
  const WorkOrderModel({
    required super.id,
    required super.ticketNumber,
    required super.customerName,
    required super.customerPhone,
    required super.itemName,
    super.itemIdentifier,
    super.includedAccessories,
    required super.issueDescription,
    super.technicianNotes,
    super.estimatedCost,
    super.finalCost,
    super.status,
    required super.createdAt,
    super.updatedAt,
    super.estimatedCompletion,
  });

  // Constructs a [WorkOrderModel] instance from a key-value map.
  factory WorkOrderModel.fromMap(Map<String, dynamic> map) {
    return WorkOrderModel(
      id: map['id'] as String,
      ticketNumber: map['ticket_number'] as String,
      customerName: map['customer_name'] as String,
      customerPhone: map['customer_phone'] as String,
      itemName: map['item_name'] as String,
      itemIdentifier: map['item_identifier'] as String?,
      includedAccessories: map['included_accessories'] as String?,
      issueDescription: map['issue_description'] as String,
      technicianNotes: map['technician_notes'] as String?,
      estimatedCost: (map['estimated_cost'] as num?)?.toDouble() ?? 0.0,
      finalCost: (map['final_cost'] as num?)?.toDouble() ?? 0.0,
      status: WorkOrderStatus.fromString(map['status'] as String? ?? 'queued'),
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: map['updated_at'] != null
      ? DateTime.parse(map['updated_at'] as String)
      : null,
      estimatedCompletion: map['estimated_completion'] != null
      ? DateTime.parse(map['estimated_completion'] as String)
      : null,
    );
  }

  // Converts this [WorkOrderModel] instance into a serializable key-value map.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ticket_number': ticketNumber,
      'customer_name': customerName,
      'customer_phone': customerPhone,
      'item_name': itemName,
      'item_identifier': itemIdentifier,
      'included_accessories': includedAccessories,
      'issue_description': issueDescription,
      'technician_notes': technicianNotes,
      'estimated_cost': estimatedCost,
      'final_cost': finalCost,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'estimated_completion': estimatedCompletion?.toIso8601String(),
    };
  }

  // Maps a domain [WorkOrder] entity into a [WorkOrderModel].
  factory WorkOrderModel.fromEntity(WorkOrder entity) {
    return WorkOrderModel(
      id: entity.id,
      ticketNumber: entity.ticketNumber,
      customerName: entity.customerName,
      customerPhone: entity.customerPhone,
      itemName: entity.itemName,
      itemIdentifier: entity.itemIdentifier,
      includedAccessories: entity.includedAccessories,
      issueDescription: entity.issueDescription,
      technicianNotes: entity.technicianNotes,
      estimatedCost: entity.estimatedCost,
      finalCost: entity.finalCost,
      status: entity.status,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      estimatedCompletion: entity.estimatedCompletion,
    );
  }
}
