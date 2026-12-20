import 'package:flutter/material.dart';

// Represents the lifecycle status of a repair work order ticket.
enum WorkOrderStatus {
  queued('Queued', Colors.orange),
  diagnosing('Diagnosing', Colors.purple),
  inProgress('In Progress', Colors.blue),
  waitingParts('Waiting for Parts', Colors.amber),
  completed('Completed', Colors.green),
  pickedUp('Picked Up', Colors.teal),
  cancelled('Cancelled', Colors.red);

  final String displayLabel;
  final Color statusColor;

  const WorkOrderStatus(this.displayLabel, this.statusColor);

  // Parses a string value into a matching [WorkOrderStatus].
  // Defaults to [WorkOrderStatus.queued] if no match is found.
  static WorkOrderStatus fromString(String value) {
    return WorkOrderStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => WorkOrderStatus.queued,
    );
  }
}
