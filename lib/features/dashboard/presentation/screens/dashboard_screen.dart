import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../work_orders/domain/entities/work_order_status.dart';
import '../../../work_orders/presentation/providers/work_order_provider.dart';

// Displays live operational counts derived from work order state.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RSMS Dashboard')),
      body: Consumer<WorkOrderProvider>(
        builder: (context, provider, _) {
          final queuedCount = provider.countByStatus(WorkOrderStatus.queued);
          final inProgressCount =
          provider.countByStatus(WorkOrderStatus.inProgress);
          final completedCount =
          provider.countByStatus(WorkOrderStatus.completed);

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today's Operational Summary",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildStatCard(
                      context,
                      'Queued',
                      queuedCount.toString(),
                      WorkOrderStatus.queued.statusColor,
                    ),
                    const SizedBox(width: 12),
                    _buildStatCard(
                      context,
                      'In Progress',
                      inProgressCount.toString(),
                      WorkOrderStatus.inProgress.statusColor,
                    ),
                    const SizedBox(width: 12),
                    _buildStatCard(
                      context,
                      'Completed',
                      completedCount.toString(),
                      WorkOrderStatus.completed.statusColor,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String count,
    Color color,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                count,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(title, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
