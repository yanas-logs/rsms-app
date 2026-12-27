import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/work_order.dart';
import '../../domain/entities/work_order_status.dart';
import '../providers/work_order_provider.dart';

// Displays full details for a single work order with technician edit controls.
class WorkOrderDetailScreen extends StatefulWidget {
  final String workOrderId;

  const WorkOrderDetailScreen({
    super.key,
    required this.workOrderId,
  });

  @override
  State<WorkOrderDetailScreen> createState() => _WorkOrderDetailScreenState();
}

class _WorkOrderDetailScreenState extends State<WorkOrderDetailScreen> {
  final _notesController = TextEditingController();
  final _finalCostController = TextEditingController();
  WorkOrderStatus? _selectedStatus;
  bool _initialized = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _notesController.dispose();
    _finalCostController.dispose();
    super.dispose();
  }

  void _syncInitialValues(WorkOrder order) {
    if (_initialized) return;
    _notesController.text = order.technicianNotes ?? '';
    _finalCostController.text =
    order.finalCost > 0 ? order.finalCost.toStringAsFixed(0) : '';
    _selectedStatus = order.status;
    _initialized = true;
  }

  Future<void> _saveChanges(WorkOrder order) async {
    setState(() => _isSaving = true);

    final parsedFinalCost =
    double.tryParse(_finalCostController.text.trim()) ?? 0.0;

    await context.read<WorkOrderProvider>().updateWorkOrderDetails(
      id: order.id,
      technicianNotes: _notesController.text,
      finalCost: parsedFinalCost,
      status: _selectedStatus ?? order.status,
    );

    if (!mounted) return;
    setState(() => _isSaving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Work order updated.')),
    );
  }

  Future<void> _confirmDelete(WorkOrder order) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Work Order'),
          content: Text(
            'Remove ticket ${order.ticketNumber} permanently?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    await context.read<WorkOrderProvider>().deleteWorkOrder(order.id);
    if (!mounted) return;
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final dateFormat = DateFormat('MMM dd, yyyy • HH:mm');

    return Consumer<WorkOrderProvider>(
      builder: (context, provider, _) {
        final order = provider.findWorkOrderById(widget.workOrderId);
        if (order == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Work Order Detail')),
            body: const Center(child: Text('Work order not found.')),
          );
        }

        _syncInitialValues(order);

        return Scaffold(
          appBar: AppBar(
            title: Text(order.ticketNumber),
            actions: [
              IconButton(
                tooltip: 'Delete Work Order',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _confirmDelete(order),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.itemName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _infoRow('Customer', order.customerName),
                      _infoRow('Phone', order.customerPhone),
                      if (order.itemIdentifier != null)
                        _infoRow('Identifier', order.itemIdentifier!),
                        if (order.includedAccessories != null)
                          _infoRow('Accessories', order.includedAccessories!),
                          _infoRow('Created', dateFormat.format(order.createdAt)),
                          _infoRow(
                            'Estimated Cost',
                            currencyFormat.format(order.estimatedCost),
                          ),
                          const Divider(height: 24),
                          Text(
                            'Reported Issue',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(order.issueDescription),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<WorkOrderStatus>(
                initialValue: _selectedStatus ?? order.status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: WorkOrderStatus.values.map((status) {
                  return DropdownMenuItem<WorkOrderStatus>(
                    value: status,
                    child: Text(status.displayLabel),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedStatus = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Technician Notes (Optional)',
                  hintText: 'Record diagnosis findings or replaced parts',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _finalCostController,
                decoration: const InputDecoration(
                  labelText: 'Final Cost in IDR',
                  hintText: 'e.g., 175000',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.payments_outlined),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _isSaving ? null : () => _saveChanges(order),
                icon: const Icon(Icons.save_outlined),
                label: const Text('Save Changes'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
