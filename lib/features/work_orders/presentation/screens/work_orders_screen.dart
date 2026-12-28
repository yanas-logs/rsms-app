import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/work_order.dart';
import '../../domain/entities/work_order_status.dart';
import '../providers/work_order_provider.dart';

// Displays the filterable list of repair shop work order tickets.
class WorkOrdersScreen extends StatelessWidget {
  const WorkOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Work Orders'),
      ),
      body: Consumer<WorkOrderProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final workOrders = provider.filteredWorkOrders;

          return Column(
            children: [
              _buildStatusFilterBar(provider),
              Expanded(
                child: workOrders.isEmpty
                ? const Center(
                  child: Text('No work orders match the selected filter.'),
                )
                : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                  itemCount: workOrders.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return _WorkOrderCard(workOrder: workOrders[index]);
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/work-orders/create'),
        icon: const Icon(Icons.add),
        label: const Text('New Ticket'),
      ),
    );
  }

  Widget _buildStatusFilterBar(WorkOrderProvider provider) {
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: const Text('All'),
              selected: provider.selectedStatusFilter == null,
              onSelected: (_) => provider.setStatusFilter(null),
            ),
          ),
          ...WorkOrderStatus.values.map((status) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(status.displayLabel),
                selected: provider.selectedStatusFilter == status,
                onSelected: (_) => provider.setStatusFilter(status),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _WorkOrderCard extends StatelessWidget {
  final WorkOrder workOrder;

  const _WorkOrderCard({required this.workOrder});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final dateFormat = DateFormat('MMM dd, yyyy • HH:mm');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/work-orders/${workOrder.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    workOrder.ticketNumber,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  _buildStatusMenu(context),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                workOrder.itemName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${workOrder.customerName} • ${workOrder.customerPhone}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                workOrder.issueDescription,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    dateFormat.format(workOrder.createdAt),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    'Est: ${currencyFormat.format(workOrder.estimatedCost)}',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusMenu(BuildContext context) {
    return PopupMenuButton<WorkOrderStatus>(
      tooltip: 'Change Status',
      onSelected: (newStatus) {
        context
        .read<WorkOrderProvider>()
        .updateWorkOrderStatus(workOrder.id, newStatus);
      },
      itemBuilder: (context) {
        return WorkOrderStatus.values.map((status) {
          return PopupMenuItem<WorkOrderStatus>(
            value: status,
            child: Row(
              children: [
                CircleAvatar(radius: 5, backgroundColor: status.statusColor),
                const SizedBox(width: 8),
                Text(status.displayLabel),
              ],
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: workOrder.status.statusColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: workOrder.status.statusColor.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              workOrder.status.displayLabel,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: workOrder.status.statusColor,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down,
              size: 16,
              color: workOrder.status.statusColor,
            ),
          ],
        ),
      ),
    );
  }
}
